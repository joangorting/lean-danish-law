import DkLaw.Basic
import DkLaw.D.A20260080529
import DkLaw.D.B20240002605

namespace DkLaw.C.B20220044805
open DkLaw

def extRefs_A20260080529_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260080529", "98", 2⟩]
def expectedExtFaults_A20260080529_0 : List ParaFault := []
theorem ext_verified_A20260080529_0 : checkExtParaRefsTo DkLaw.D.A20260080529.law extRefs_A20260080529_0 = expectedExtFaults_A20260080529_0 := by decide +kernel

def extRefs_B20240002605_0 : List ExtParaRef := [⟨"§ 1", "B20240002605", "4", 1⟩]
def expectedExtFaults_B20240002605_0 : List ParaFault := []
theorem ext_verified_B20240002605_0 : checkExtParaRefsTo DkLaw.D.B20240002605.law extRefs_B20240002605_0 = expectedExtFaults_B20240002605_0 := by decide +kernel

end DkLaw.C.B20220044805
