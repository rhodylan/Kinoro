import React from 'react'

import { Page, Text, View, Document, StyleSheet, Image } from '@react-pdf/renderer';
import KinoroCertificate from '../../assets/Kinoro_Certificate.png'

const CertTemplate = ({ order }) => {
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
    custtext: {
      fontSize: 50,
      textAlign: 'center',
      margin: 10,
      fontFamily: 'Helvetica-Bold',
      color: '#333',
    },
  });

  return (
    <Document>
      <Page size="A3" style={styles.page} orientation="landscape">
        <Image src={KinoroCertificate} style={styles.backgroundImage} />
        <View style={styles.container}>
          <Text style={styles.subtext}>
            This is to note that the customer has successfully placed the order on {order.orderDateCreated}.
          </Text>
          <Text style={styles.custtext}>
            {order.customer.custName}
          </Text>
          <Text style={styles.subtext}>
            Huge gratitude towards your actions on environmental sustainability.
          </Text>
        </View>
      </Page>
    </Document>
  );
}

export default CertTemplate