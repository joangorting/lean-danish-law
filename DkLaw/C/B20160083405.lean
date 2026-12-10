import DkLaw.Basic
import DkLaw.D.A20190121729

namespace DkLaw.C.B20160083405
open DkLaw

def extRefs_A20190121729_0 : List ExtParaRef := [⟨"§ 5", "A20190121729", "3", 2⟩, ⟨"§ 22", "A20190121729", "37", 0⟩, ⟨"§ 28", "A20190121729", "37 a", 0⟩, ⟨"Indledning (hjemmel)", "A20190121729", "26", 0⟩, ⟨"Indledning (hjemmel)", "A20190121729", "37", 5⟩, ⟨"Indledning (hjemmel)", "A20190121729", "46", 0⟩, ⟨"Indledning (hjemmel)", "A20190121729", "52", 0⟩, ⟨"Indledning (hjemmel)", "A20190121729", "70", 2⟩, ⟨"Indledning (hjemmel)", "A20190121729", "78", 0⟩, ⟨"Indledning (hjemmel)", "A20190121729", "82", 6⟩, ⟨"Indledning (hjemmel)", "A20190121729", "84", 4⟩]
def expectedExtFaults_A20190121729_0 : List ParaFault := []
theorem ext_verified_A20190121729_0 : checkExtParaRefsTo DkLaw.D.A20190121729.law extRefs_A20190121729_0 = expectedExtFaults_A20190121729_0 := by decide +kernel

end DkLaw.C.B20160083405
