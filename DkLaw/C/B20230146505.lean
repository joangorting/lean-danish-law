import DkLaw.Basic
import DkLaw.D.A20250103829
import DkLaw.D.A20260064229
import DkLaw.D.A20260068029

namespace DkLaw.C.B20230146505
open DkLaw

def extRefs_A20250103829_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20250103829", "19", 0⟩, ⟨"§ 1, stk. 2", "A20250103829", "21", 0⟩]
def expectedExtFaults_A20250103829_0 : List ParaFault := []
theorem ext_verified_A20250103829_0 : checkExtParaRefsTo DkLaw.D.A20250103829.law extRefs_A20250103829_0 = expectedExtFaults_A20250103829_0 := by decide +kernel

def extRefs_A20260064229_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260064229", "13", 1⟩, ⟨"§ 1, stk. 2", "A20260064229", "83", 0⟩, ⟨"Indledning (hjemmel)", "A20260064229", "83", 2⟩]
def expectedExtFaults_A20260064229_0 : List ParaFault := []
theorem ext_verified_A20260064229_0 : checkExtParaRefsTo DkLaw.D.A20260064229.law extRefs_A20260064229_0 = expectedExtFaults_A20260064229_0 := by decide +kernel

def extRefs_A20260068029_0 : List ExtParaRef := [⟨"§ 1, stk. 6", "A20260068029", "16", 0⟩]
def expectedExtFaults_A20260068029_0 : List ParaFault := []
theorem ext_verified_A20260068029_0 : checkExtParaRefsTo DkLaw.D.A20260068029.law extRefs_A20260068029_0 = expectedExtFaults_A20260068029_0 := by decide +kernel

end DkLaw.C.B20230146505
