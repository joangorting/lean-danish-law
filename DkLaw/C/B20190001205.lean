import DkLaw.Basic
import DkLaw.D.A20210128429
import DkLaw.D.A20260042729
import DkLaw.D.B20190000705

namespace DkLaw.C.B20190001205
open DkLaw

def extRefs_A20210128429_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20210128429", "20", 0⟩]
def expectedExtFaults_A20210128429_0 : List ParaFault := []
theorem ext_verified_A20210128429_0 : checkExtParaRefsTo DkLaw.D.A20210128429.law extRefs_A20210128429_0 = expectedExtFaults_A20210128429_0 := by decide +kernel

def extRefs_A20260042729_0 : List ExtParaRef := [⟨"§ 2", "A20260042729", "58", 1⟩, ⟨"§ 3", "A20260042729", "54", 2⟩, ⟨"§ 4", "A20260042729", "36", 1⟩, ⟨"§ 6, stk. 1", "A20260042729", "57", 0⟩]
def expectedExtFaults_A20260042729_0 : List ParaFault := []
theorem ext_verified_A20260042729_0 : checkExtParaRefsTo DkLaw.D.A20260042729.law extRefs_A20260042729_0 = expectedExtFaults_A20260042729_0 := by decide +kernel

def extRefs_B20190000705_0 : List ExtParaRef := [⟨"§ 4", "B20190000705", "19", 0⟩, ⟨"§ 4", "B20190000705", "21", 0⟩, ⟨"§ 5", "B20190000705", "7", 0⟩]
def expectedExtFaults_B20190000705_0 : List ParaFault := []
theorem ext_verified_B20190000705_0 : checkExtParaRefsTo DkLaw.D.B20190000705.law extRefs_B20190000705_0 = expectedExtFaults_B20190000705_0 := by decide +kernel

end DkLaw.C.B20190001205
