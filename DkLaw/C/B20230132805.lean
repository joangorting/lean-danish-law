import DkLaw.Basic
import DkLaw.D.A20260011829
import DkLaw.D.B20100065905

namespace DkLaw.C.B20230132805
open DkLaw

def extRefs_A20260011829_0 : List ExtParaRef := [⟨"§ 1", "A20260011829", "105", 2⟩, ⟨"Indledning (hjemmel)", "A20260011829", "105", 3⟩]
def expectedExtFaults_A20260011829_0 : List ParaFault := []
theorem ext_verified_A20260011829_0 : checkExtParaRefsTo DkLaw.D.A20260011829.law extRefs_A20260011829_0 = expectedExtFaults_A20260011829_0 := by decide +kernel

def extRefs_B20100065905_0 : List ExtParaRef := [⟨"§ 2", "B20100065905", "8", 2⟩]
def expectedExtFaults_B20100065905_0 : List ParaFault := []
theorem ext_verified_B20100065905_0 : checkExtParaRefsTo DkLaw.D.B20100065905.law extRefs_B20100065905_0 = expectedExtFaults_B20100065905_0 := by decide +kernel

end DkLaw.C.B20230132805
