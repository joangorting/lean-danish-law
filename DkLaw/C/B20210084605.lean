import DkLaw.Basic
import DkLaw.D.A20060022529
import DkLaw.D.A20060022629
import DkLaw.D.A20060066729

namespace DkLaw.C.B20210084605
open DkLaw

def extRefs_A20060022529_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20060022529", "17", 2⟩, ⟨"Indledning (hjemmel)", "A20060022529", "26", 3⟩]
def expectedExtFaults_A20060022529_0 : List ParaFault := []
theorem ext_verified_A20060022529_0 : checkExtParaRefsTo DkLaw.D.A20060022529.law extRefs_A20060022529_0 = expectedExtFaults_A20060022529_0 := by decide +kernel

def extRefs_A20060022629_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20060022629", "4", 1⟩]
def expectedExtFaults_A20060022629_0 : List ParaFault := []
theorem ext_verified_A20060022629_0 : checkExtParaRefsTo DkLaw.D.A20060022629.law extRefs_A20060022629_0 = expectedExtFaults_A20060022629_0 := by decide +kernel

def extRefs_A20060066729_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20060066729", "4", 3⟩]
def expectedExtFaults_A20060066729_0 : List ParaFault := []
theorem ext_verified_A20060066729_0 : checkExtParaRefsTo DkLaw.D.A20060066729.law extRefs_A20060066729_0 = expectedExtFaults_A20060066729_0 := by decide +kernel

end DkLaw.C.B20210084605
