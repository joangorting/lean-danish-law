import DkLaw.Basic
import DkLaw.D.A20260011929

namespace DkLaw.C.B20260103505
open DkLaw

def extRefs_A20260011929_0 : List ExtParaRef := [⟨"§ 9", "A20260011929", "51", 1⟩, ⟨"§ 12, stk. 3", "A20260011929", "51", 1⟩, ⟨"§ 20", "A20260011929", "51", 1⟩, ⟨"Indledning (hjemmel)", "A20260011929", "6", 2⟩, ⟨"Indledning (hjemmel)", "A20260011929", "27", 0⟩, ⟨"Indledning (hjemmel)", "A20260011929", "28", 0⟩, ⟨"Indledning (hjemmel)", "A20260011929", "29", 0⟩, ⟨"Indledning (hjemmel)", "A20260011929", "30", 0⟩, ⟨"Indledning (hjemmel)", "A20260011929", "31", 0⟩, ⟨"Indledning (hjemmel)", "A20260011929", "54", 2⟩]
def expectedExtFaults_A20260011929_0 : List ParaFault := []
theorem ext_verified_A20260011929_0 : checkExtParaRefsTo DkLaw.D.A20260011929.law extRefs_A20260011929_0 = expectedExtFaults_A20260011929_0 := by decide +kernel

end DkLaw.C.B20260103505
