import DkLaw.Basic
import DkLaw.D.A20240105129

namespace DkLaw.C.B20190124405
open DkLaw

def extRefs_A20240105129_0 : List ExtParaRef := [⟨"§ 24, stk. 3", "A20240105129", "7", 5⟩, ⟨"Indledning (hjemmel)", "A20240105129", "3", 10⟩, ⟨"Indledning (hjemmel)", "A20240105129", "3", 11⟩, ⟨"Indledning (hjemmel)", "A20240105129", "5", 8⟩, ⟨"Indledning (hjemmel)", "A20240105129", "6", 4⟩, ⟨"Indledning (hjemmel)", "A20240105129", "7", 6⟩, ⟨"Indledning (hjemmel)", "A20240105129", "9", 3⟩, ⟨"Indledning (hjemmel)", "A20240105129", "20", 10⟩, ⟨"Indledning (hjemmel)", "A20240105129", "20", 11⟩, ⟨"Indledning (hjemmel)", "A20240105129", "21", 5⟩, ⟨"Indledning (hjemmel)", "A20240105129", "30", 2⟩, ⟨"Indledning (hjemmel)", "A20240105129", "34", 2⟩, ⟨"Indledning (hjemmel)", "A20240105129", "35", 3⟩]
def expectedExtFaults_A20240105129_0 : List ParaFault := []
theorem ext_verified_A20240105129_0 : checkExtParaRefsTo DkLaw.D.A20240105129.law extRefs_A20240105129_0 = expectedExtFaults_A20240105129_0 := by decide +kernel

end DkLaw.C.B20190124405
