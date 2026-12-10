import DkLaw.Basic
import DkLaw.D.A20240104029
import DkLaw.D.A20250116429

namespace DkLaw.C.B20070157005
open DkLaw

def extRefs_A20240104029_0 : List ExtParaRef := [⟨"§ 4, stk. 3", "A20240104029", "6", 0⟩]
def expectedExtFaults_A20240104029_0 : List ParaFault := []
theorem ext_verified_A20240104029_0 : checkExtParaRefsTo DkLaw.D.A20240104029.law extRefs_A20240104029_0 = expectedExtFaults_A20240104029_0 := by decide +kernel

def extRefs_A20250116429_0 : List ExtParaRef := [⟨"§ 1", "A20250116429", "4 a", 1⟩, ⟨"§ 3", "A20250116429", "3", 0⟩, ⟨"§ 3", "A20250116429", "8", 1⟩, ⟨"§ 4, stk. 1", "A20250116429", "6", 2⟩, ⟨"§ 5, stk. 1", "A20250116429", "6", 3⟩, ⟨"Indledning (hjemmel)", "A20250116429", "4 a", 4⟩, ⟨"Indledning (hjemmel)", "A20250116429", "4 a", 5⟩, ⟨"Indledning (hjemmel)", "A20250116429", "9", 3⟩, ⟨"Indledning (hjemmel)", "A20250116429", "13", 0⟩, ⟨"Indledning (hjemmel)", "A20250116429", "17", 2⟩, ⟨"Indledning (hjemmel)", "A20250116429", "19", 0⟩, ⟨"Indledning (hjemmel)", "A20250116429", "20", 1⟩]
def expectedExtFaults_A20250116429_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20250116429 § 4 a, stk. 4", "stk_out_of_range"⟩, ⟨"Indledning (hjemmel)", "A20250116429 § 4 a, stk. 5", "stk_out_of_range"⟩, ⟨"Indledning (hjemmel)", "A20250116429 § 19", "repealed_para"⟩, ⟨"Indledning (hjemmel)", "A20250116429 § 20", "repealed_para"⟩]
theorem ext_verified_A20250116429_0 : checkExtParaRefsTo DkLaw.D.A20250116429.law extRefs_A20250116429_0 = expectedExtFaults_A20250116429_0 := by decide +kernel

end DkLaw.C.B20070157005
