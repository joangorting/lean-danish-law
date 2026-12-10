import DkLaw.Basic
import DkLaw.D.A20220118429
import DkLaw.D.A20230069029

namespace DkLaw.C.B20220084705
open DkLaw

def extRefs_A20220118429_0 : List ExtParaRef := [⟨"§ 5, stk. 2", "A20220118429", "11", 2⟩, ⟨"§ 5, stk. 3", "A20220118429", "11", 2⟩, ⟨"§ 5, stk. 3", "A20220118429", "11", 3⟩, ⟨"§ 6, stk. 1", "A20220118429", "16", 2⟩, ⟨"§ 10", "A20220118429", "2", 0⟩, ⟨"§ 12, stk. 1", "A20220118429", "16", 2⟩, ⟨"§ 18, stk. 1", "A20220118429", "19", 1⟩, ⟨"§ 18, stk. 2", "A20220118429", "19", 0⟩, ⟨"§ 20", "A20220118429", "30", 0⟩, ⟨"Indledning (hjemmel)", "A20220118429", "11", 0⟩, ⟨"Indledning (hjemmel)", "A20220118429", "16", 3⟩, ⟨"Indledning (hjemmel)", "A20220118429", "19", 2⟩, ⟨"Indledning (hjemmel)", "A20220118429", "20", 0⟩]
def expectedExtFaults_A20220118429_0 : List ParaFault := []
theorem ext_verified_A20220118429_0 : checkExtParaRefsTo DkLaw.D.A20220118429.law extRefs_A20220118429_0 = expectedExtFaults_A20220118429_0 := by decide +kernel

def extRefs_A20230069029_0 : List ExtParaRef := [⟨"§ 4, stk. 2", "A20230069029", "3", 0⟩]
def expectedExtFaults_A20230069029_0 : List ParaFault := []
theorem ext_verified_A20230069029_0 : checkExtParaRefsTo DkLaw.D.A20230069029.law extRefs_A20230069029_0 = expectedExtFaults_A20230069029_0 := by decide +kernel

end DkLaw.C.B20220084705
