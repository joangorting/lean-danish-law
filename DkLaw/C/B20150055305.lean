import DkLaw.Basic
import DkLaw.D.A20210128429
import DkLaw.D.A20260068029
import DkLaw.D.A20260079329
import DkLaw.D.A20260097029

namespace DkLaw.C.B20150055305
open DkLaw

def extRefs_A20210128429_0 : List ExtParaRef := [⟨"§ 4, stk. 3", "A20210128429", "7", 0⟩, ⟨"§ 4, stk. 3", "A20210128429", "8 a", 1⟩, ⟨"§ 4, stk. 3", "A20210128429", "8 a", 2⟩]
def expectedExtFaults_A20210128429_0 : List ParaFault := []
theorem ext_verified_A20210128429_0 : checkExtParaRefsTo DkLaw.D.A20210128429.law extRefs_A20210128429_0 = expectedExtFaults_A20210128429_0 := by decide +kernel

def extRefs_A20260068029_0 : List ExtParaRef := [⟨"§ 13", "A20260068029", "64 a", 0⟩]
def expectedExtFaults_A20260068029_0 : List ParaFault := []
theorem ext_verified_A20260068029_0 : checkExtParaRefsTo DkLaw.D.A20260068029.law extRefs_A20260068029_0 = expectedExtFaults_A20260068029_0 := by decide +kernel

def extRefs_A20260079329_0 : List ExtParaRef := [⟨"§ 8", "A20260079329", "14", 0⟩, ⟨"§ 11, stk. 3", "A20260079329", "106", 0⟩, ⟨"Indledning (hjemmel)", "A20260079329", "85 a", 8⟩]
def expectedExtFaults_A20260079329_0 : List ParaFault := []
theorem ext_verified_A20260079329_0 : checkExtParaRefsTo DkLaw.D.A20260079329.law extRefs_A20260079329_0 = expectedExtFaults_A20260079329_0 := by decide +kernel

def extRefs_A20260097029_0 : List ExtParaRef := [⟨"§ 4, stk. 5", "A20260097029", "33", 4⟩, ⟨"§ 4, stk. 5", "A20260097029", "33", 5⟩, ⟨"§ 4, stk. 5", "A20260097029", "33", 6⟩, ⟨"§ 4, stk. 5", "A20260097029", "33", 7⟩, ⟨"§ 4, stk. 5", "A20260097029", "33", 8⟩]
def expectedExtFaults_A20260097029_0 : List ParaFault := []
theorem ext_verified_A20260097029_0 : checkExtParaRefsTo DkLaw.D.A20260097029.law extRefs_A20260097029_0 = expectedExtFaults_A20260097029_0 := by decide +kernel

end DkLaw.C.B20150055305
