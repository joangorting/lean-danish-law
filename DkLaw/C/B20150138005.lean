import DkLaw.Basic
import DkLaw.D.A20230109129

namespace DkLaw.C.B20150138005
open DkLaw

def extRefs_A20230109129_0 : List ExtParaRef := [⟨"§ 2", "A20230109129", "9", 0⟩, ⟨"Indledning (hjemmel)", "A20230109129", "5", 6⟩, ⟨"Indledning (hjemmel)", "A20230109129", "5", 7⟩, ⟨"Indledning (hjemmel)", "A20230109129", "102", 1⟩, ⟨"Indledning (hjemmel)", "A20230109129", "103", 7⟩, ⟨"Indledning (hjemmel)", "A20230109129", "113", 4⟩]
def expectedExtFaults_A20230109129_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20230109129 § 5, stk. 6", "stk_out_of_range"⟩, ⟨"Indledning (hjemmel)", "A20230109129 § 5, stk. 7", "stk_out_of_range"⟩]
theorem ext_verified_A20230109129_0 : checkExtParaRefsTo DkLaw.D.A20230109129.law extRefs_A20230109129_0 = expectedExtFaults_A20230109129_0 := by decide +kernel

end DkLaw.C.B20150138005
