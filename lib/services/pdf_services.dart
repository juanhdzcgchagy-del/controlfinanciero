import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

class PdfService {

  static Future<void> generarReporte({
    required List ingresos,
    required List gastos,
  }) async {

    final pdf = pw.Document();

    double totalIngresos = 0;
    double totalGastos = 0;

    for (var i in ingresos) {
      totalIngresos += (i["monto"] as num).toDouble();
    }

    for (var g in gastos) {
      totalGastos += (g["monto"] as num).toDouble();
    }

    final balance = totalIngresos - totalGastos;

    pdf.addPage(
      pw.Page(
        build: (context) {
          return pw.Padding(
            padding: const pw.EdgeInsets.all(20),
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [

                // =========================
                // HEADER
                // =========================
                pw.Center(
                  child: pw.Text(
                    "CONTROL FINANCIERO",
                    style: pw.TextStyle(
                      fontSize: 22,
                      fontWeight: pw.FontWeight.bold,
                    ),
                  ),
                ),

                pw.SizedBox(height: 5),

                pw.Center(
                  child: pw.Text(
                    "Estado de cuenta personal",
                    style: const pw.TextStyle(fontSize: 12),
                  ),
                ),

                pw.Divider(),

                pw.SizedBox(height: 10),

                // =========================
                // RESUMEN
                // =========================
                pw.Container(
                  padding: const pw.EdgeInsets.all(10),
                  decoration: pw.BoxDecoration(
                    border: pw.Border.all(),
                  ),
                  child: pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [

                      pw.Text(
                        "RESUMEN FINANCIERO",
                        style: pw.TextStyle(
                          fontWeight: pw.FontWeight.bold,
                        ),
                      ),

                      pw.SizedBox(height: 5),

                      pw.Text(
                        "Ingresos: \$${totalIngresos.toStringAsFixed(2)}",
                      ),

                      pw.Text(
                        "Gastos: \$${totalGastos.toStringAsFixed(2)}",
                      ),

                      pw.Text(
                        "Balance: \$${balance.toStringAsFixed(2)}",
                      ),
                    ],
                  ),
                ),

                pw.SizedBox(height: 20),

                // =========================
                // INGRESOS
                // =========================
                pw.Text(
                  "INGRESOS",
                  style: pw.TextStyle(
                    fontSize: 16,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),

                pw.SizedBox(height: 5),

                pw.Column(
                  children: ingresos.map((e) {
                    return pw.Row(
                      mainAxisAlignment:
                          pw.MainAxisAlignment.spaceBetween,
                      children: [
                        pw.Text(e['concepto'].toString()),
                        pw.Text("\$${e['monto']}"),
                      ],
                    );
                  }).toList(),
                ),

                pw.SizedBox(height: 15),

                // =========================
                // GASTOS
                // =========================
                pw.Text(
                  "GASTOS",
                  style: pw.TextStyle(
                    fontSize: 16,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),

                pw.SizedBox(height: 5),

                pw.Column(
                  children: gastos.map((e) {
                    return pw.Row(
                      mainAxisAlignment:
                          pw.MainAxisAlignment.spaceBetween,
                      children: [
                        pw.Text(e['descripcion'].toString()),
                        pw.Text("\$${e['monto']}"),
                      ],
                    );
                  }).toList(),
                ),
              ],
            ),
          );
        },
      ),
    );

    await Printing.layoutPdf(
      onLayout: (format) async => pdf.save(),
    );
  }
}