import DkLaw.Basic
import DkLaw.D.A20140043329
import DkLaw.D.A20180030930
import DkLaw.D.A20180170530
import DkLaw.D.A20190008829
import DkLaw.D.A20190008929
import DkLaw.D.A20190009029
import DkLaw.D.A20190009129
import DkLaw.D.A20190127029
import DkLaw.D.A20200135029
import DkLaw.D.A20230109329
import DkLaw.D.A20240101429
import DkLaw.D.A20240115029
import DkLaw.D.A20250129829
import DkLaw.D.A20260011829
import DkLaw.D.A20260043229
import DkLaw.D.A20260043329
import DkLaw.D.A20260064129
import DkLaw.D.A20260064229
import DkLaw.D.A20260095329
import DkLaw.D.A20260098229

namespace DkLaw.C.A20250129429
open DkLaw

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"§ 152 d, stk. 2", "A20140043329", "28", 1⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

def extRefs_A20180030930_0 : List ExtParaRef := [⟨"§ 299 a", "A20180030930", "4", 0⟩, ⟨"§ 299 a", "A20180030930", "18", 1⟩]
def expectedExtFaults_A20180030930_0 : List ParaFault := []
theorem ext_verified_A20180030930_0 : checkExtParaRefsTo DkLaw.D.A20180030930.law extRefs_A20180030930_0 = expectedExtFaults_A20180030930_0 := by decide +kernel

def extRefs_A20180170530_0 : List ExtParaRef := [⟨"§ 57", "A20180170530", "12", 0⟩, ⟨"§ 57", "A20180170530", "14", 0⟩, ⟨"§ 74 b", "A20180170530", "12", 0⟩, ⟨"§ 74 b", "A20180170530", "14", 0⟩]
def expectedExtFaults_A20180170530_0 : List ParaFault := []
theorem ext_verified_A20180170530_0 : checkExtParaRefsTo DkLaw.D.A20180170530.law extRefs_A20180170530_0 = expectedExtFaults_A20180170530_0 := by decide +kernel

def extRefs_A20190008829_0 : List ExtParaRef := [⟨"§ 299 b", "A20190008829", "42", 2⟩]
def expectedExtFaults_A20190008829_0 : List ParaFault := []
theorem ext_verified_A20190008829_0 : checkExtParaRefsTo DkLaw.D.A20190008829.law extRefs_A20190008829_0 = expectedExtFaults_A20190008829_0 := by decide +kernel

def extRefs_A20190008929_0 : List ExtParaRef := [⟨"§ 299 b", "A20190008929", "36", 2⟩]
def expectedExtFaults_A20190008929_0 : List ParaFault := []
theorem ext_verified_A20190008929_0 : checkExtParaRefsTo DkLaw.D.A20190008929.law extRefs_A20190008929_0 = expectedExtFaults_A20190008929_0 := by decide +kernel

def extRefs_A20190009029_0 : List ExtParaRef := [⟨"§ 299 b", "A20190009029", "57", 2⟩]
def expectedExtFaults_A20190009029_0 : List ParaFault := []
theorem ext_verified_A20190009029_0 : checkExtParaRefsTo DkLaw.D.A20190009029.law extRefs_A20190009029_0 = expectedExtFaults_A20190009029_0 := by decide +kernel

def extRefs_A20190009129_0 : List ExtParaRef := [⟨"§ 299 b", "A20190009129", "54", 2⟩]
def expectedExtFaults_A20190009129_0 : List ParaFault := []
theorem ext_verified_A20190009129_0 : checkExtParaRefsTo DkLaw.D.A20190009129.law extRefs_A20190009129_0 = expectedExtFaults_A20190009129_0 := by decide +kernel

def extRefs_A20190127029_0 : List ExtParaRef := [⟨"§ 79 c, stk. 2", "A20190127029", "6 b", 0⟩, ⟨"§ 81 c, stk. 1", "A20190127029", "6 a", 1⟩, ⟨"§ 81 e", "A20190127029", "6 a", 1⟩, ⟨"§ 81 f", "A20190127029", "6 a", 1⟩, ⟨"§ 81 f", "A20190127029", "6 f", 1⟩]
def expectedExtFaults_A20190127029_0 : List ParaFault := [⟨"§ 79 c, stk. 2", "A20190127029 § 6 b", "missing_para"⟩, ⟨"§ 81 f", "A20190127029 § 6 f", "missing_para"⟩]
theorem ext_verified_A20190127029_0 : checkExtParaRefsTo DkLaw.D.A20190127029.law extRefs_A20190127029_0 = expectedExtFaults_A20190127029_0 := by decide +kernel

def extRefs_A20200135029_0 : List ExtParaRef := [⟨"§ 299 b", "A20200135029", "91", 0⟩, ⟨"§ 299 b", "A20200135029", "94", 2⟩]
def expectedExtFaults_A20200135029_0 : List ParaFault := []
theorem ext_verified_A20200135029_0 : checkExtParaRefsTo DkLaw.D.A20200135029.law extRefs_A20200135029_0 = expectedExtFaults_A20200135029_0 := by decide +kernel

def extRefs_A20230109329_0 : List ExtParaRef := [⟨"§ 299 b", "A20230109329", "76", 2⟩, ⟨"§ 299 b", "A20230109329", "77", 2⟩]
def expectedExtFaults_A20230109329_0 : List ParaFault := []
theorem ext_verified_A20230109329_0 : checkExtParaRefsTo DkLaw.D.A20230109329.law extRefs_A20230109329_0 = expectedExtFaults_A20230109329_0 := by decide +kernel

def extRefs_A20240101429_0 : List ExtParaRef := [⟨"§ 124, stk. 1", "A20240101429", "14", 0⟩, ⟨"§ 124, stk. 1", "A20240101429", "16", 0⟩, ⟨"§ 143", "A20240101429", "23", 2⟩]
def expectedExtFaults_A20240101429_0 : List ParaFault := []
theorem ext_verified_A20240101429_0 : checkExtParaRefsTo DkLaw.D.A20240101429.law extRefs_A20240101429_0 = expectedExtFaults_A20240101429_0 := by decide +kernel

def extRefs_A20240115029_0 : List ExtParaRef := [⟨"§ 299 c, stk. 1", "A20240115029", "23", 4⟩]
def expectedExtFaults_A20240115029_0 : List ParaFault := []
theorem ext_verified_A20240115029_0 : checkExtParaRefsTo DkLaw.D.A20240115029.law extRefs_A20240115029_0 = expectedExtFaults_A20240115029_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 10 a, stk. 3", "A20250129829", "985 a", 0⟩, ⟨"§ 79 d, stk. 1", "A20250129829", "776 a", 0⟩, ⟨"§ 79 d, stk. 3", "A20250129829", "792 e", 1⟩, ⟨"§ 79 d, stk. 3", "A20250129829", "792 e", 2⟩, ⟨"§ 94, stk. 5", "A20250129829", "157 a", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_A20260011829_0 : List ExtParaRef := [⟨"§ 241", "A20260011829", "54", 1⟩, ⟨"§ 241", "A20260011829", "54", 2⟩, ⟨"§ 249", "A20260011829", "54", 1⟩, ⟨"§ 249", "A20260011829", "54", 2⟩]
def expectedExtFaults_A20260011829_0 : List ParaFault := []
theorem ext_verified_A20260011829_0 : checkExtParaRefsTo DkLaw.D.A20260011829.law extRefs_A20260011829_0 = expectedExtFaults_A20260011829_0 := by decide +kernel

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 290 b, stk. 1", "A20260043229", "373", 6⟩, ⟨"§ 290 b, stk. 1", "A20260043229", "373", 8⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := []
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

def extRefs_A20260043329_0 : List ExtParaRef := [⟨"§ 290 b, stk. 2", "A20260043329", "78", 2⟩]
def expectedExtFaults_A20260043329_0 : List ParaFault := []
theorem ext_verified_A20260043329_0 : checkExtParaRefsTo DkLaw.D.A20260043329.law extRefs_A20260043329_0 = expectedExtFaults_A20260043329_0 := by decide +kernel

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 73 a, stk. 1", "A20260064129", "108", 0⟩, ⟨"§ 74 a, stk. 4", "A20260064129", "66", 1⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := [⟨"§ 74 a, stk. 4", "A20260064129 § 66", "missing_para"⟩]
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

def extRefs_A20260064229_0 : List ExtParaRef := [⟨"§ 57", "A20260064229", "32", 0⟩]
def expectedExtFaults_A20260064229_0 : List ParaFault := []
theorem ext_verified_A20260064229_0 : checkExtParaRefsTo DkLaw.D.A20260064229.law extRefs_A20260064229_0 = expectedExtFaults_A20260064229_0 := by decide +kernel

def extRefs_A20260095329_0 : List ExtParaRef := [⟨"§ 79 d, stk. 1", "A20260095329", "40 b", 0⟩, ⟨"§ 124, stk. 1", "A20260095329", "36", 0⟩, ⟨"§ 125 a", "A20260095329", "59", 8⟩]
def expectedExtFaults_A20260095329_0 : List ParaFault := []
theorem ext_verified_A20260095329_0 : checkExtParaRefsTo DkLaw.D.A20260095329.law extRefs_A20260095329_0 = expectedExtFaults_A20260095329_0 := by decide +kernel

def extRefs_A20260098229_0 : List ExtParaRef := [⟨"§ 79 d, stk. 1", "A20260098229", "61", 0⟩]
def expectedExtFaults_A20260098229_0 : List ParaFault := []
theorem ext_verified_A20260098229_0 : checkExtParaRefsTo DkLaw.D.A20260098229.law extRefs_A20260098229_0 = expectedExtFaults_A20260098229_0 := by decide +kernel

end DkLaw.C.A20250129429
