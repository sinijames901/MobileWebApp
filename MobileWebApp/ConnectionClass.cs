using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Data;
using System.Data.SqlClient;

namespace MobileWebApp
{
    public class ConnectionClass
    {
        SqlConnection cn;
        SqlCommand cmd;

        public ConnectionClass()
        {
            cn = new SqlConnection(
                @"Data Source=(LocalDB)\Local;Initial Catalog=Online Shop Management System;Integrated Security=True;"
            );
        }

        public int fn_ExeNonQuery(string sqlQuery) //insert,delete,update
        {
            if (cn.State == ConnectionState.Open)
            {
                cn.Close();
            }
            cmd = new SqlCommand(sqlQuery, cn);
            cn.Open();
            int i = cmd.ExecuteNonQuery();
            cn.Close();
            return i;
        }

        public string fn_ExeScalar(string sqlQuery) // select
        {
            if (cn.State == ConnectionState.Open)
            {
                cn.Close();
            }

            cmd = new SqlCommand(sqlQuery, cn);
            cn.Open();
            string s = cmd.ExecuteScalar().ToString();
            cn.Close();
            return s;
        }


        public SqlDataReader fn_ExeReader(string sqlQuery)
        {
            if (cn.State == ConnectionState.Open)
            {
                cn.Close();
            }

            cmd = new SqlCommand(sqlQuery, cn);
            cn.Open();
            SqlDataReader dr = cmd.ExecuteReader();
            return dr;
        }

        public DataSet fn_Adapter_DataSet(string sqlQuery)
        {
            if (cn.State == ConnectionState.Open)
            {
                cn.Close();
            }
            SqlDataAdapter da = new SqlDataAdapter(sqlQuery, cn);
            DataSet ds = new DataSet();
            da.Fill(ds);
            return ds;
        }

        public DataTable fn_adapter_DataTable(string sqlQuery)
        {
            if (cn.State == ConnectionState.Open)
            {
                cn.Close();
            }
            SqlDataAdapter da = new SqlDataAdapter(sqlQuery, cn);
            DataTable dt = new DataTable();
            da.Fill(dt);
            return dt;
        }
    }
}