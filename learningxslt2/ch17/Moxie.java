/*
 * Moxie JAXP XSLT processor
 */

import java.io.File;
import java.io.FileOutputStream;
import javax.xml.transform.OutputKeys;
import javax.xml.transform.Transformer;
import javax.xml.transform.TransformerFactory;
import javax.xml.transform.stream.StreamResult;
import javax.xml.transform.stream.StreamSource;

public class Moxie {

    public static void main(String[] args) throws Exception {

       /* Output file flag */
       boolean file = false;

       /* Default system property for the Xalan processor */
       System.setProperty("javax.xml.transform.TransformerFactory",
           "org.apache.xalan.processor.TransformerFactoryImpl");

       /* Usage strings */
       String info = "Moxie JAXP XSLT processor";
       String usage = "\nUsage: java -jar moxie.jar";
       String parms = " source stylesheet [result]";

       /* Test arguments */
       if (args.length == 0) {
           System.out.println(info + usage + parms);
           System.exit(1);
       } else if (args.length == 3) {
           file = true;
       } else if (args.length > 3) {
           System.out.println("Too many arguments; exit.");
           System.exit(1);
       }

       /* XML source document and stylesheet */
       File source = new File(args[0]);
       File stylesheet = new File(args[1]);

       /* Set up source and result streams */
       StreamSource src = new StreamSource(source);
       StreamSource style = new StreamSource(stylesheet);
       StreamResult out;
       if (file) {
           FileOutputStream outFile = new FileOutputStream(args[2]);
           out = new StreamResult(outFile);
       } else {    
           out = new StreamResult(System.out);
       }

       /* Create transformer */
       TransformerFactory factory = TransformerFactory.newInstance();
       Transformer xf = factory.newTransformer(style);

       /* Set output encoding property */
       xf.setOutputProperty(OutputKeys.ENCODING, "US-ASCII"); // encoding
       xf.setOutputProperty(OutputKeys.INDENT, "yes");        // indent 

       /* Perform the transformation */
       xf.transform(src, out);

    }

}
