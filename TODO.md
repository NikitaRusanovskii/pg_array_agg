## Условные обозначения
- ✅ -- Выполнено
- ⏳ -- В процессе
- ❎ -- Аргументировано отклонено
- ❓ -- необходима помощь для решения вопроса
- 📝 -- К выполнению

## Критические

- **Валидация AST в prepare-фазе: строковые операторы упорядочивания** - README запрещает `>`, `>=`, `<`, `<=` для строк, код разрешает через `pgaa_cmp_op`/`bttextcmp` 📝
- **Валидация AST: float-модуло** - README говорит «ошибка», но на пустом массиве и `{NULL}` ошибки нет. Перенести проверку типа в prepare. 📝
- **Валидация AST: `% 0`** - делитель-литерал виден в prepare, но проверка только в `pgaa_mod_op` при выполнении. На пустом массиве - `0`. 📝
- **`PG_TRY`/`PG_FINALLY` в `pgaa_execute_predicate`** - восстановление `CurrentMemoryContext` и `MemoryContextReset(execution_ctx)` при longjmp 📝
- **Cleanup в `array_any`/`all`/`none`/`count_if` через `PG_FINALLY`** - переписать на флаг + один `PG_RETURN`, чтобы `PG_FREE_IF_COPY`, `array_free_iterator`, `pgaa_free_predicate` вызывались на error-path. 📝
- **Per-comparison `MemoryContext` в `array_count`/`array_min`/`array_max`** - утечки на toasted-элементах; `PG_DETOAST_DATUM_COPY` для by-ref в `min`/`max`. 📝
- **`pfree` до `ereport` в `pgaa_prepare_predicate`** на error-path `yyparse` - иначе утечка до конца транзакции. 📝
- **Негативные тесты на всё выше** - включая пустой массив и `ARRAY[NULL]` (сейчас возвращают `0`/`true` без ошибки). 📝

- **Числа с экспоненциальной частью** - пока что не парсятся

## Риски и неоднозначности

- **Объяснить в README семантику пустого предиката для `array_all`** - сейчас для непустого массива `false`, для пустого `true`.⏳
- **README: `double precision` MIN неверен** - `1,00E-307` → `-1,79E+308`. 📝

## Стиль и оформление

- **`F1.03.02`** - «functions need» → «function needs» / «requires» в сообщении об ошибке. 📝
- **`pgindent --check` в CI** 📝

## Тесты

- **Большие массивы** - написать тесты на больших массивах, проверить верность выполнения. Проверить с помощью valgrind. Проверить, накапливается ли память.