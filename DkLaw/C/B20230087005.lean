import DkLaw.Basic
import DkLaw.D.A20230020529

namespace DkLaw.C.B20230087005
open DkLaw

def extRefs_A20230020529_0 : List ExtParaRef := [⟨"§ 8", "A20230020529", "14", 4⟩, ⟨"§ 9", "A20230020529", "39", 1⟩, ⟨"§ 17", "A20230020529", "13", 1⟩, ⟨"§ 17", "A20230020529", "13", 2⟩, ⟨"§ 17", "A20230020529", "39", 3⟩, ⟨"§ 17", "A20230020529", "19", 3⟩, ⟨"§ 18", "A20230020529", "11", 1⟩, ⟨"§ 18", "A20230020529", "11", 2⟩, ⟨"§ 23, stk. 1", "A20230020529", "16 b", 1⟩, ⟨"Indledning (hjemmel)", "A20230020529", "38", 2⟩, ⟨"Indledning (hjemmel)", "A20230020529", "38", 3⟩, ⟨"Indledning (hjemmel)", "A20230020529", "38", 4⟩, ⟨"Indledning (hjemmel)", "A20230020529", "39", 2⟩, ⟨"Indledning (hjemmel)", "A20230020529", "39", 5⟩, ⟨"Indledning (hjemmel)", "A20230020529", "130", 2⟩]
def expectedExtFaults_A20230020529_0 : List ParaFault := [⟨"§ 17", "A20230020529 § 13", "repealed_para"⟩, ⟨"§ 17", "A20230020529 § 13", "repealed_para"⟩]
theorem ext_verified_A20230020529_0 : checkExtParaRefsTo DkLaw.D.A20230020529.law extRefs_A20230020529_0 = expectedExtFaults_A20230020529_0 := by decide +kernel

end DkLaw.C.B20230087005
