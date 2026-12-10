import DkLaw.Basic
import DkLaw.D.A20200011629
import DkLaw.D.A20240005329

namespace DkLaw.C.B19890055305
open DkLaw

def extRefs_A20200011629_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20200011629", "16", 0⟩, ⟨"§ 1, stk. 1", "A20200011629", "17", 2⟩, ⟨"§ 1, stk. 1", "A20200011629", "17 a", 1⟩, ⟨"§ 1, stk. 1", "A20200011629", "18 a", 1⟩, ⟨"§ 1, stk. 1", "A20200011629", "18 a", 2⟩, ⟨"§ 1, stk. 1", "A20200011629", "18 a", 3⟩, ⟨"§ 1, stk. 1", "A20200011629", "18 a", 4⟩, ⟨"§ 1, stk. 1", "A20200011629", "20", 1⟩, ⟨"§ 1, stk. 2", "A20200011629", "16", 0⟩, ⟨"§ 1, stk. 2", "A20200011629", "17", 2⟩, ⟨"§ 1, stk. 2", "A20200011629", "17 a", 1⟩, ⟨"§ 1, stk. 2", "A20200011629", "18 a", 1⟩, ⟨"§ 1, stk. 2", "A20200011629", "18 a", 2⟩, ⟨"§ 1, stk. 2", "A20200011629", "18 a", 3⟩, ⟨"§ 1, stk. 2", "A20200011629", "18 a", 4⟩, ⟨"§ 1, stk. 2", "A20200011629", "20", 1⟩, ⟨"§ 2, stk. 1", "A20200011629", "16", 1⟩, ⟨"§ 2, stk. 1", "A20200011629", "17 a", 1⟩, ⟨"§ 2, stk. 1", "A20200011629", "18 a", 1⟩]
def expectedExtFaults_A20200011629_0 : List ParaFault := [⟨"§ 1, stk. 1", "A20200011629 § 17 a", "missing_para"⟩, ⟨"§ 1, stk. 1", "A20200011629 § 18 a", "missing_para"⟩, ⟨"§ 1, stk. 1", "A20200011629 § 18 a", "missing_para"⟩, ⟨"§ 1, stk. 1", "A20200011629 § 18 a", "missing_para"⟩, ⟨"§ 1, stk. 1", "A20200011629 § 18 a", "missing_para"⟩, ⟨"§ 1, stk. 2", "A20200011629 § 17 a", "missing_para"⟩, ⟨"§ 1, stk. 2", "A20200011629 § 18 a", "missing_para"⟩, ⟨"§ 1, stk. 2", "A20200011629 § 18 a", "missing_para"⟩, ⟨"§ 1, stk. 2", "A20200011629 § 18 a", "missing_para"⟩, ⟨"§ 1, stk. 2", "A20200011629 § 18 a", "missing_para"⟩, ⟨"§ 2, stk. 1", "A20200011629 § 17 a", "missing_para"⟩, ⟨"§ 2, stk. 1", "A20200011629 § 18 a", "missing_para"⟩]
theorem ext_verified_A20200011629_0 : checkExtParaRefsTo DkLaw.D.A20200011629.law extRefs_A20200011629_0 = expectedExtFaults_A20200011629_0 := by decide +kernel

def extRefs_A20240005329_0 : List ExtParaRef := [⟨"§ 3, stk. 3", "A20240005329", "11 c", 3⟩]
def expectedExtFaults_A20240005329_0 : List ParaFault := [⟨"§ 3, stk. 3", "A20240005329 § 11 c", "missing_para"⟩]
theorem ext_verified_A20240005329_0 : checkExtParaRefsTo DkLaw.D.A20240005329.law extRefs_A20240005329_0 = expectedExtFaults_A20240005329_0 := by decide +kernel

end DkLaw.C.B19890055305
