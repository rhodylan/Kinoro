import React from 'react'

import { Page, Text, View, Document, StyleSheet, Image } from '@react-pdf/renderer';
import KinoroBackground from '../../assets/Kinoro_ThankYou.png'

const PDFTemplate = ({ order }) => {
  const styles = StyleSheet.create({
    page: {
      flexDirection: 'column',
      backgroundColor: '#E4E4E4',
      padding: 0,
    },
    container: {
      position: 'absolute',
      top: 0,
      left: 0,
      right: 0,
      bottom: 0,
      display: 'flex',
      flexDirection: 'column',
      justifyContent: 'center',
      alignItems: 'center',
      padding: 40,
    },
    text: {
      fontSize: 58,
      textAlign: 'center',
      margin: 10,
      fontFamily: 'Helvetica-Bold',
      color: '#333',
    },
    subtext: {
      fontSize: 30,
      textAlign: 'center',
      margin: 10,
      fontFamily: 'Helvetica',
      color: '#555',
    },
  });

  return (
    <Document>
      <Page size="A3" style={styles.page} orientation="landscape">
        <Image src={KinoroBackground} style={styles.backgroundImage} />
        <View style={styles.container}>
          <Text style={styles.text}>Thank you!</Text>
          <Text style={styles.subtext}>
            This is to note that {order.customer.custName} has successfully placed the order on {order.orderDateCreated}.
          </Text>
          <Text style={styles.subtext}>
            <b>Your Description</b>
          </Text>
          <Text style={styles.subtext}>
            {order.orderDesc}
          </Text>
        </View>
      </Page>
    </Document>
  );
}

export default PDFTemplate