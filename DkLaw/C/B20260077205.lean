import DkLaw.Basic
import DkLaw.D.A20210128429
import DkLaw.D.A20230067830
import DkLaw.D.A20230151029
import DkLaw.D.A20240046029

namespace DkLaw.C.B20260077205
open DkLaw

def extRefs_A20210128429_0 : List ExtParaRef := [⟨"§ 6, stk. 1", "A20210128429", "6", 0⟩, ⟨"§ 6, stk. 1", "A20210128429", "8 c", 0⟩, ⟨"§ 6, stk. 1", "A20210128429", "7", 0⟩, ⟨"§ 6, stk. 1", "A20210128429", "19", 0⟩, ⟨"§ 6, stk. 1", "A20210128429", "7 a", 0⟩, ⟨"§ 6, stk. 1", "A20210128429", "8", 0⟩]
def expectedExtFaults_A20210128429_0 : List ParaFault := []
theorem ext_verified_A20210128429_0 : checkExtParaRefsTo DkLaw.D.A20210128429.law extRefs_A20210128429_0 = expectedExtFaults_A20210128429_0 := by decide +kernel

def extRefs_A20230067830_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20230067830", "13", 0⟩, ⟨"§ 1, stk. 2", "A20230067830", "19", 0⟩, ⟨"§ 1, stk. 2", "A20230067830", "13", 5⟩, ⟨"§ 1, stk. 2", "A20230067830", "13", 6⟩, ⟨"§ 1, stk. 2", "A20230067830", "13", 7⟩, ⟨"§ 1, stk. 2", "A20230067830", "31", 3⟩, ⟨"§ 1, stk. 2", "A20230067830", "17", 4⟩, ⟨"§ 1, stk. 2", "A20230067830", "17", 5⟩, ⟨"§ 1, stk. 2", "A20230067830", "17", 8⟩]
def expectedExtFaults_A20230067830_0 : List ParaFault := [⟨"§ 1, stk. 2", "A20230067830 § 13, stk. 7", "stk_out_of_range"⟩, ⟨"§ 1, stk. 2", "A20230067830 § 17, stk. 5", "stk_out_of_range"⟩, ⟨"§ 1, stk. 2", "A20230067830 § 17, stk. 8", "stk_out_of_range"⟩]
theorem ext_verified_A20230067830_0 : checkExtParaRefsTo DkLaw.D.A20230067830.law extRefs_A20230067830_0 = expectedExtFaults_A20230067830_0 := by decide +kernel

def extRefs_A20230151029_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20230151029", "5", 0⟩, ⟨"§ 1, stk. 2", "A20230151029", "6", 0⟩]
def expectedExtFaults_A20230151029_0 : List ParaFault := []
theorem ext_verified_A20230151029_0 : checkExtParaRefsTo DkLaw.D.A20230151029.law extRefs_A20230151029_0 = expectedExtFaults_A20230151029_0 := by decide +kernel

def extRefs_A20240046029_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240046029", "48", 6⟩, ⟨"Indledning (hjemmel)", "A20240046029", "52", 4⟩, ⟨"Indledning (hjemmel)", "A20240046029", "54", 0⟩, ⟨"Indledning (hjemmel)", "A20240046029", "55 a", 0⟩]
def expectedExtFaults_A20240046029_0 : List ParaFault := []
theorem ext_verified_A20240046029_0 : checkExtParaRefsTo DkLaw.D.A20240046029.law extRefs_A20240046029_0 = expectedExtFaults_A20240046029_0 := by decide +kernel

end DkLaw.C.B20260077205
