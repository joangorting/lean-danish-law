import DkLaw.Basic
import DkLaw.D.A20120010129
import DkLaw.D.A20200011529

namespace DkLaw.C.B20240132905
open DkLaw

def extRefs_A20120010129_0 : List ExtParaRef := [⟨"§ 25", "A20120010129", "3", 0⟩]
def expectedExtFaults_A20120010129_0 : List ParaFault := []
theorem ext_verified_A20120010129_0 : checkExtParaRefsTo DkLaw.D.A20120010129.law extRefs_A20120010129_0 = expectedExtFaults_A20120010129_0 := by decide +kernel

def extRefs_A20200011529_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20200011529", "6", 1⟩, ⟨"§ 2, stk. 1", "A20200011529", "7", 0⟩, ⟨"§ 2, stk. 3", "A20200011529", "6", 0⟩, ⟨"§ 2, stk. 3", "A20200011529", "7", 0⟩, ⟨"§ 2, stk. 4", "A20200011529", "7", 0⟩, ⟨"§ 11, stk. 1", "A20200011529", "9", 3⟩, ⟨"§ 17, stk. 1", "A20200011529", "7", 0⟩, ⟨"§ 19, stk. 4", "A20200011529", "7", 0⟩, ⟨"§ 30, stk. 2", "A20200011529", "17", 0⟩, ⟨"§ 31", "A20200011529", "6", 0⟩, ⟨"Indledning (hjemmel)", "A20200011529", "9", 2⟩, ⟨"Indledning (hjemmel)", "A20200011529", "9", 3⟩, ⟨"Indledning (hjemmel)", "A20200011529", "9", 4⟩, ⟨"Indledning (hjemmel)", "A20200011529", "9", 5⟩, ⟨"Indledning (hjemmel)", "A20200011529", "10", 2⟩, ⟨"Indledning (hjemmel)", "A20200011529", "10", 3⟩]
def expectedExtFaults_A20200011529_0 : List ParaFault := [⟨"§ 30, stk. 2", "A20200011529 § 17", "missing_para"⟩]
theorem ext_verified_A20200011529_0 : checkExtParaRefsTo DkLaw.D.A20200011529.law extRefs_A20200011529_0 = expectedExtFaults_A20200011529_0 := by decide +kernel

end DkLaw.C.B20240132905
