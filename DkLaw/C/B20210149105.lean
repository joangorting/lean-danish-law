import DkLaw.Basic
import DkLaw.D.A20230125629
import DkLaw.D.A20260043229
import DkLaw.D.A20260046429

namespace DkLaw.C.B20210149105
open DkLaw

def extRefs_A20230125629_0 : List ExtParaRef := [⟨"§ 1", "A20230125629", "4", 0⟩, ⟨"§ 2, stk. 1", "A20230125629", "2", 1⟩, ⟨"§ 2, stk. 2", "A20230125629", "2", 2⟩, ⟨"§ 2, stk. 3", "A20230125629", "6", 0⟩, ⟨"§ 3, stk. 1", "A20230125629", "3", 1⟩, ⟨"§ 3, stk. 2", "A20230125629", "3", 2⟩, ⟨"§ 3, stk. 3", "A20230125629", "3", 1⟩, ⟨"§ 3, stk. 3", "A20230125629", "3", 2⟩, ⟨"§ 3, stk. 3", "A20230125629", "6", 1⟩, ⟨"§ 5, stk. 1", "A20230125629", "5", 5⟩, ⟨"§ 5, stk. 1", "A20230125629", "6", 0⟩, ⟨"§ 5, stk. 3", "A20230125629", "5", 5⟩, ⟨"§ 5, stk. 3", "A20230125629", "29", 1⟩, ⟨"§ 5, stk. 3", "A20230125629", "29", 2⟩, ⟨"§ 7, stk. 1", "A20230125629", "6", 1⟩, ⟨"§ 7, stk. 2", "A20230125629", "5", 0⟩, ⟨"§ 7, stk. 2", "A20230125629", "10", 0⟩, ⟨"§ 7, stk. 2", "A20230125629", "14", 0⟩, ⟨"§ 7, stk. 2", "A20230125629", "1", 2⟩, ⟨"§ 8", "A20230125629", "6", 1⟩, ⟨"§ 9", "A20230125629", "6", 1⟩, ⟨"§ 10, stk. 1", "A20230125629", "6", 1⟩, ⟨"§ 11, stk. 1", "A20230125629", "6", 1⟩, ⟨"§ 12, stk. 1", "A20230125629", "7", 1⟩, ⟨"§ 12, stk. 1", "A20230125629", "11", 0⟩, ⟨"§ 12, stk. 2", "A20230125629", "7", 1⟩, ⟨"§ 12, stk. 2", "A20230125629", "6", 0⟩, ⟨"§ 12, stk. 2", "A20230125629", "11", 0⟩, ⟨"§ 13, stk. 1", "A20230125629", "7", 1⟩, ⟨"§ 13, stk. 1", "A20230125629", "11", 0⟩, ⟨"§ 13, stk. 2", "A20230125629", "7", 1⟩, ⟨"§ 13, stk. 2", "A20230125629", "6", 0⟩, ⟨"§ 13, stk. 2", "A20230125629", "11", 0⟩, ⟨"§ 14, stk. 1", "A20230125629", "7", 1⟩, ⟨"§ 14, stk. 1", "A20230125629", "11", 0⟩, ⟨"§ 14, stk. 2", "A20230125629", "7", 1⟩, ⟨"§ 14, stk. 2", "A20230125629", "6", 0⟩, ⟨"§ 14, stk. 2", "A20230125629", "11", 0⟩]
def expectedExtFaults_A20230125629_0 : List ParaFault := []
theorem ext_verified_A20230125629_0 : checkExtParaRefsTo DkLaw.D.A20230125629.law extRefs_A20230125629_0 = expectedExtFaults_A20230125629_0 := by decide +kernel

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 11, stk. 3", "A20260043229", "343 q", 0⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := [⟨"§ 11, stk. 3", "A20260043229 § 343 q", "missing_para"⟩]
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

def extRefs_A20260046429_0 : List ExtParaRef := [⟨"§ 11, stk. 3", "A20260046429", "3", 0⟩]
def expectedExtFaults_A20260046429_0 : List ParaFault := []
theorem ext_verified_A20260046429_0 : checkExtParaRefsTo DkLaw.D.A20260046429.law extRefs_A20260046429_0 = expectedExtFaults_A20260046429_0 := by decide +kernel

end DkLaw.C.B20210149105
