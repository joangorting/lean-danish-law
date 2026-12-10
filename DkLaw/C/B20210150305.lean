import DkLaw.Basic
import DkLaw.D.A20230109129

namespace DkLaw.C.B20210150305
open DkLaw

def extRefs_A20230109129_0 : List ExtParaRef := [⟨"§ 15, stk. 1", "A20230109129", "107", 0⟩, ⟨"Indledning (hjemmel)", "A20230109129", "5", 7⟩, ⟨"Indledning (hjemmel)", "A20230109129", "6", 2⟩, ⟨"Indledning (hjemmel)", "A20230109129", "102", 1⟩, ⟨"Indledning (hjemmel)", "A20230109129", "103", 7⟩, ⟨"Indledning (hjemmel)", "A20230109129", "113", 4⟩, ⟨"Indledning (hjemmel)", "A20230109129", "117", 0⟩]
def expectedExtFaults_A20230109129_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20230109129 § 5, stk. 7", "stk_out_of_range"⟩]
theorem ext_verified_A20230109129_0 : checkExtParaRefsTo DkLaw.D.A20230109129.law extRefs_A20230109129_0 = expectedExtFaults_A20230109129_0 := by decide +kernel

end DkLaw.C.B20210150305
