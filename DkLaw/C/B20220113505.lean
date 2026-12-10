import DkLaw.Basic
import DkLaw.D.A20230105229

namespace DkLaw.C.B20220113505
open DkLaw

def extRefs_A20230105229_0 : List ExtParaRef := [⟨"§ 1", "A20230105229", "2", 1⟩, ⟨"Indledning (hjemmel)", "A20230105229", "2", 0⟩, ⟨"Indledning (hjemmel)", "A20230105229", "4", 0⟩, ⟨"Indledning (hjemmel)", "A20230105229", "7", 0⟩, ⟨"Indledning (hjemmel)", "A20230105229", "9", 1⟩, ⟨"Indledning (hjemmel)", "A20230105229", "9 a", 1⟩, ⟨"Indledning (hjemmel)", "A20230105229", "9 a", 2⟩, ⟨"Indledning (hjemmel)", "A20230105229", "12", 1⟩, ⟨"Indledning (hjemmel)", "A20230105229", "12", 2⟩, ⟨"Indledning (hjemmel)", "A20230105229", "13", 2⟩]
def expectedExtFaults_A20230105229_0 : List ParaFault := []
theorem ext_verified_A20230105229_0 : checkExtParaRefsTo DkLaw.D.A20230105229.law extRefs_A20230105229_0 = expectedExtFaults_A20230105229_0 := by decide +kernel

end DkLaw.C.B20220113505
