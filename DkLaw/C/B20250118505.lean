import DkLaw.Basic
import DkLaw.D.A20180069030
import DkLaw.D.A20250128629

namespace DkLaw.C.B20250118505
open DkLaw

def extRefs_A20180069030_0 : List ExtParaRef := [⟨"§ 11, stk. 3", "A20180069030", "5", 1⟩]
def expectedExtFaults_A20180069030_0 : List ParaFault := []
theorem ext_verified_A20180069030_0 : checkExtParaRefsTo DkLaw.D.A20180069030.law extRefs_A20180069030_0 = expectedExtFaults_A20180069030_0 := by decide +kernel

def extRefs_A20250128629_0 : List ExtParaRef := [⟨"§ 1", "A20250128629", "14", 1⟩, ⟨"§ 7, stk. 1", "A20250128629", "14", 1⟩, ⟨"Indledning (hjemmel)", "A20250128629", "11", 4⟩, ⟨"Indledning (hjemmel)", "A20250128629", "14", 2⟩]
def expectedExtFaults_A20250128629_0 : List ParaFault := []
theorem ext_verified_A20250128629_0 : checkExtParaRefsTo DkLaw.D.A20250128629.law extRefs_A20250128629_0 = expectedExtFaults_A20250128629_0 := by decide +kernel

end DkLaw.C.B20250118505
