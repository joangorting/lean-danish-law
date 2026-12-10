import DkLaw.Basic
import DkLaw.D.A20230109129
import DkLaw.D.A20260011829

namespace DkLaw.C.B20160044305
open DkLaw

def extRefs_A20230109129_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230109129", "39", 2⟩, ⟨"Indledning (hjemmel)", "A20230109129", "112", 1⟩]
def expectedExtFaults_A20230109129_0 : List ParaFault := []
theorem ext_verified_A20230109129_0 : checkExtParaRefsTo DkLaw.D.A20230109129.law extRefs_A20230109129_0 = expectedExtFaults_A20230109129_0 := by decide +kernel

def extRefs_A20260011829_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260011829", "32 a", 2⟩, ⟨"Indledning (hjemmel)", "A20260011829", "134 a", 1⟩]
def expectedExtFaults_A20260011829_0 : List ParaFault := []
theorem ext_verified_A20260011829_0 : checkExtParaRefsTo DkLaw.D.A20260011829.law extRefs_A20260011829_0 = expectedExtFaults_A20260011829_0 := by decide +kernel

end DkLaw.C.B20160044305
