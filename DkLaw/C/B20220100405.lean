import DkLaw.Basic
import DkLaw.D.A20210144529

namespace DkLaw.C.B20220100405
open DkLaw

def extRefs_A20210144529_0 : List ExtParaRef := [⟨"§ 2", "A20210144529", "13 g", 1⟩, ⟨"Indledning (hjemmel)", "A20210144529", "13 e", 5⟩, ⟨"Indledning (hjemmel)", "A20210144529", "13 g", 5⟩]
def expectedExtFaults_A20210144529_0 : List ParaFault := [⟨"§ 2", "A20210144529 § 13 g", "missing_para"⟩, ⟨"Indledning (hjemmel)", "A20210144529 § 13 e", "missing_para"⟩, ⟨"Indledning (hjemmel)", "A20210144529 § 13 g", "missing_para"⟩]
theorem ext_verified_A20210144529_0 : checkExtParaRefsTo DkLaw.D.A20210144529.law extRefs_A20210144529_0 = expectedExtFaults_A20210144529_0 := by decide +kernel

end DkLaw.C.B20220100405
