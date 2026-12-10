import DkLaw.Basic
import DkLaw.D.A20200079930

namespace DkLaw.C.B20220077405
open DkLaw

def extRefs_A20200079930_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20200079930", "8", 0⟩, ⟨"Indledning (hjemmel)", "A20200079930", "8 a", 0⟩, ⟨"Indledning (hjemmel)", "A20200079930", "26", 2⟩, ⟨"Indledning (hjemmel)", "A20200079930", "31", 1⟩, ⟨"Indledning (hjemmel)", "A20200079930", "31", 2⟩, ⟨"Indledning (hjemmel)", "A20200079930", "37", 6⟩]
def expectedExtFaults_A20200079930_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20200079930 § 8 a", "missing_para"⟩]
theorem ext_verified_A20200079930_0 : checkExtParaRefsTo DkLaw.D.A20200079930.law extRefs_A20200079930_0 = expectedExtFaults_A20200079930_0 := by decide +kernel

end DkLaw.C.B20220077405
