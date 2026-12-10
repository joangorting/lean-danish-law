import DkLaw.Basic
import DkLaw.D.A20240126829

namespace DkLaw.C.B20200082505
open DkLaw

def extRefs_A20240126829_0 : List ExtParaRef := [⟨"§ 2", "A20240126829", "10", 0⟩, ⟨"Indledning (hjemmel)", "A20240126829", "7", 0⟩, ⟨"Indledning (hjemmel)", "A20240126829", "14", 6⟩, ⟨"Indledning (hjemmel)", "A20240126829", "15", 5⟩, ⟨"Indledning (hjemmel)", "A20240126829", "16", 2⟩, ⟨"Indledning (hjemmel)", "A20240126829", "18", 4⟩, ⟨"Indledning (hjemmel)", "A20240126829", "27", 5⟩, ⟨"Indledning (hjemmel)", "A20240126829", "28", 4⟩, ⟨"Indledning (hjemmel)", "A20240126829", "41", 2⟩]
def expectedExtFaults_A20240126829_0 : List ParaFault := []
theorem ext_verified_A20240126829_0 : checkExtParaRefsTo DkLaw.D.A20240126829.law extRefs_A20240126829_0 = expectedExtFaults_A20240126829_0 := by decide +kernel

end DkLaw.C.B20200082505
