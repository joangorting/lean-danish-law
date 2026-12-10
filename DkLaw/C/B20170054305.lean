import DkLaw.Basic
import DkLaw.D.A20230109129

namespace DkLaw.C.B20170054305
open DkLaw

def extRefs_A20230109129_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230109129", "56", 0⟩, ⟨"Indledning (hjemmel)", "A20230109129", "64", 4⟩, ⟨"Indledning (hjemmel)", "A20230109129", "102", 1⟩]
def expectedExtFaults_A20230109129_0 : List ParaFault := []
theorem ext_verified_A20230109129_0 : checkExtParaRefsTo DkLaw.D.A20230109129.law extRefs_A20230109129_0 = expectedExtFaults_A20230109129_0 := by decide +kernel

end DkLaw.C.B20170054305
