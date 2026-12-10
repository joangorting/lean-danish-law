import DkLaw.Basic
import DkLaw.D.A20240023029

namespace DkLaw.C.B20140052405
open DkLaw

def extRefs_A20240023029_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240023029", "3", 1⟩, ⟨"Indledning (hjemmel)", "A20240023029", "3", 2⟩, ⟨"Indledning (hjemmel)", "A20240023029", "3 a", 1⟩, ⟨"Indledning (hjemmel)", "A20240023029", "3 a", 2⟩]
def expectedExtFaults_A20240023029_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20240023029 § 3 a", "missing_para"⟩, ⟨"Indledning (hjemmel)", "A20240023029 § 3 a", "missing_para"⟩]
theorem ext_verified_A20240023029_0 : checkExtParaRefsTo DkLaw.D.A20240023029.law extRefs_A20240023029_0 = expectedExtFaults_A20240023029_0 := by decide +kernel

end DkLaw.C.B20140052405
