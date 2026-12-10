import DkLaw.Basic
import DkLaw.D.A20210128429
import DkLaw.D.A20230101029
import DkLaw.D.A20240090729
import DkLaw.D.A20260079329
import DkLaw.D.A20260097029

namespace DkLaw.C.A20220044530
open DkLaw

def extRefs_A20210128429_0 : List ExtParaRef := [⟨"§ 4, stk. 2", "A20210128429", "7", 0⟩]
def expectedExtFaults_A20210128429_0 : List ParaFault := []
theorem ext_verified_A20210128429_0 : checkExtParaRefsTo DkLaw.D.A20210128429.law extRefs_A20210128429_0 = expectedExtFaults_A20210128429_0 := by decide +kernel

def extRefs_A20230101029_0 : List ExtParaRef := [⟨"§ 1", "A20230101029", "6", 1⟩, ⟨"§ 1", "A20230101029", "6", 2⟩]
def expectedExtFaults_A20230101029_0 : List ParaFault := []
theorem ext_verified_A20230101029_0 : checkExtParaRefsTo DkLaw.D.A20230101029.law extRefs_A20230101029_0 = expectedExtFaults_A20230101029_0 := by decide +kernel

def extRefs_A20240090729_0 : List ExtParaRef := [⟨"§ 4, stk. 2", "A20240090729", "17 b", 2⟩]
def expectedExtFaults_A20240090729_0 : List ParaFault := []
theorem ext_verified_A20240090729_0 : checkExtParaRefsTo DkLaw.D.A20240090729.law extRefs_A20240090729_0 = expectedExtFaults_A20240090729_0 := by decide +kernel

def extRefs_A20260079329_0 : List ExtParaRef := [⟨"§ 7, stk. 2", "A20260079329", "34", 0⟩, ⟨"§ 7, stk. 2", "A20260079329", "81", 0⟩]
def expectedExtFaults_A20260079329_0 : List ParaFault := [⟨"§ 7, stk. 2", "A20260079329 § 34", "repealed_para"⟩]
theorem ext_verified_A20260079329_0 : checkExtParaRefsTo DkLaw.D.A20260079329.law extRefs_A20260079329_0 = expectedExtFaults_A20260079329_0 := by decide +kernel

def extRefs_A20260097029_0 : List ExtParaRef := [⟨"§ 7, stk. 2", "A20260097029", "14", 1⟩, ⟨"§ 7, stk. 2", "A20260097029", "14", 2⟩]
def expectedExtFaults_A20260097029_0 : List ParaFault := []
theorem ext_verified_A20260097029_0 : checkExtParaRefsTo DkLaw.D.A20260097029.law extRefs_A20260097029_0 = expectedExtFaults_A20260097029_0 := by decide +kernel

end DkLaw.C.A20220044530
