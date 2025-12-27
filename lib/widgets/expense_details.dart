import 'package:expense_tracker/model/expense.dart';
import 'package:flutter/material.dart';

class ExpenseDetails extends StatelessWidget {
  const ExpenseDetails({super.key, required this.expense});
  final Expense expense;

  @override
  Widget build(BuildContext context) {
    final isDarkMode =
        MediaQuery.of(context).platformBrightness == Brightness.dark;
    final isLandscape =
        MediaQuery.of(context).orientation == Orientation.landscape;

    return Scaffold(
      appBar: AppBar(title: Text('${expense.title} Details')),
      body: isLandscape
          ? Row(
              children: [
                // Left half: Image/Icon placeholder
                Expanded(
                  child: Container(
                    width: double.infinity,
                    color: isDarkMode
                        ? Theme.of(context).colorScheme.primary.withOpacity(0.1)
                        : Theme.of(
                            context,
                          ).colorScheme.primaryContainer.withOpacity(0.2),
                    child: Center(
                      child: Icon(
                        categoryicons[expense.category] ?? Icons.error,
                        size: 100,
                        color: isDarkMode
                            ? Theme.of(context).colorScheme.secondary
                            : Theme.of(context).colorScheme.primary,
                      ),
                    ),
                  ),
                ),
                // Right half: Expense details
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Title: ${expense.title}',
                          style: Theme.of(context).textTheme.titleLarge
                              ?.copyWith(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'Amount: \$${expense.amount.toStringAsFixed(2)}',
                          style: Theme.of(
                            context,
                          ).textTheme.bodyLarge?.copyWith(fontSize: 18),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Date: ${expense.formattedDate}',
                          style: Theme.of(
                            context,
                          ).textTheme.bodyLarge?.copyWith(fontSize: 18),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Category: ${expense.category.name.toUpperCase()}',
                          style: Theme.of(
                            context,
                          ).textTheme.bodyLarge?.copyWith(fontSize: 18),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            )
          : Column(
              children: [
                // Top half: Image/Icon placeholder
                Expanded(
                  child: Container(
                    width: double.infinity,
                    color: isDarkMode
                        ? Theme.of(
                            context,
                          ).colorScheme.primary.withValues(alpha: 0.1)
                        : Theme.of(
                            context,
                          ).colorScheme.primaryContainer.withValues(alpha: 0.2),
                    child: Center(
                      child: Icon(
                        categoryicons[expense.category] ?? Icons.error,
                        size: 100,
                        color: isDarkMode
                            ? Theme.of(context).colorScheme.secondary
                            : Theme.of(context).colorScheme.primary,
                      ),
                    ),
                  ),
                ),
                // Bottom half: Expense details
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Title: ${expense.title}',
                          style: Theme.of(context).textTheme.titleLarge
                              ?.copyWith(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: const Color.fromARGB(255, 83, 19, 211),
                              ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'Amount: \$${expense.amount.toStringAsFixed(2)}',
                          style: Theme.of(context).textTheme.bodyLarge
                              ?.copyWith(
                                fontSize: 18,
                                color: const Color.fromARGB(255, 9, 215, 47),
                              ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Date: ${expense.formattedDate}',
                          style: Theme.of(context).textTheme.bodyLarge
                              ?.copyWith(
                                fontSize: 18,
                                color: const Color.fromARGB(255, 194, 25, 177),
                              ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Category: ${expense.category.name.toUpperCase()}',
                          style: Theme.of(context).textTheme.bodyLarge
                              ?.copyWith(
                                fontSize: 18,
                                color: const Color.fromARGB(255, 22, 116, 199),
                              ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}
