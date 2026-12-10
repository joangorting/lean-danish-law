import DkLaw.Basic
import DkLaw.D.A20210128429
import DkLaw.D.A20240046029
import DkLaw.D.A20240124329
import DkLaw.D.A20250103829
import DkLaw.D.A20250129429
import DkLaw.D.A20260038729
import DkLaw.D.A20260064229
import DkLaw.D.A20260068029
import DkLaw.D.A20260087029
import DkLaw.D.A20260102429

namespace DkLaw.C.A20250060329
open DkLaw

def extRefs_A20210128429_0 : List ExtParaRef := [⟨"§ 1 a, stk. 1", "A20210128429", "7", 1⟩, ⟨"§ 1 a, stk. 1", "A20210128429", "7", 3⟩, ⟨"§ 1 a, stk. 2", "A20210128429", "14", 0⟩, ⟨"§ 1 a, stk. 3", "A20210128429", "20", 0⟩]
def expectedExtFaults_A20210128429_0 : List ParaFault := []
theorem ext_verified_A20210128429_0 : checkExtParaRefsTo DkLaw.D.A20210128429.law extRefs_A20210128429_0 = expectedExtFaults_A20210128429_0 := by decide +kernel

def extRefs_A20240046029_0 : List ExtParaRef := [⟨"§ 1 a, stk. 2", "A20240046029", "1", 0⟩, ⟨"§ 2, stk. 1", "A20240046029", "1", 0⟩, ⟨"§ 4, stk. 1", "A20240046029", "1", 0⟩]
def expectedExtFaults_A20240046029_0 : List ParaFault := []
theorem ext_verified_A20240046029_0 : checkExtParaRefsTo DkLaw.D.A20240046029.law extRefs_A20240046029_0 = expectedExtFaults_A20240046029_0 := by decide +kernel

def extRefs_A20240124329_0 : List ExtParaRef := [⟨"§ 1 a, stk. 4", "A20240124329", "10 a", 0⟩, ⟨"§ 1 a, stk. 4", "A20240124329", "12 a", 0⟩, ⟨"§ 1 a, stk. 4", "A20240124329", "29 a", 0⟩, ⟨"§ 1 a, stk. 5", "A20240124329", "16", 1⟩]
def expectedExtFaults_A20240124329_0 : List ParaFault := []
theorem ext_verified_A20240124329_0 : checkExtParaRefsTo DkLaw.D.A20240124329.law extRefs_A20240124329_0 = expectedExtFaults_A20240124329_0 := by decide +kernel

def extRefs_A20250103829_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20250103829", "12", 2⟩, ⟨"§ 2, stk. 1", "A20250103829", "44 e", 2⟩]
def expectedExtFaults_A20250103829_0 : List ParaFault := []
theorem ext_verified_A20250103829_0 : checkExtParaRefsTo DkLaw.D.A20250103829.law extRefs_A20250103829_0 = expectedExtFaults_A20250103829_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 4 c, stk. 1", "A20250129429", "101 a", 1⟩, ⟨"§ 4 c, stk. 1", "A20250129429", "114 c", 3⟩, ⟨"§ 4 c, stk. 1", "A20250129429", "114 d", 0⟩, ⟨"§ 4 c, stk. 1", "A20250129429", "114 e", 0⟩, ⟨"§ 4 c, stk. 1", "A20250129429", "114 g", 0⟩, ⟨"§ 4 c, stk. 1", "A20250129429", "114 j", 1⟩, ⟨"§ 4 d, stk. 3", "A20250129429", "101 a", 1⟩, ⟨"§ 4 d, stk. 3", "A20250129429", "114 c", 3⟩, ⟨"§ 4 d, stk. 3", "A20250129429", "114 d", 0⟩, ⟨"§ 4 d, stk. 3", "A20250129429", "114 e", 0⟩, ⟨"§ 4 d, stk. 3", "A20250129429", "114 g", 0⟩, ⟨"§ 4 d, stk. 3", "A20250129429", "114 j", 1⟩, ⟨"§ 4 e, stk. 1", "A20250129429", "81 a", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20260038729_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20260038729", "2 a", 3⟩]
def expectedExtFaults_A20260038729_0 : List ParaFault := []
theorem ext_verified_A20260038729_0 : checkExtParaRefsTo DkLaw.D.A20260038729.law extRefs_A20260038729_0 = expectedExtFaults_A20260038729_0 := by decide +kernel

def extRefs_A20260064229_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20260064229", "38", 7⟩, ⟨"§ 4, stk. 7", "A20260064229", "42", 0⟩]
def expectedExtFaults_A20260064229_0 : List ParaFault := []
theorem ext_verified_A20260064229_0 : checkExtParaRefsTo DkLaw.D.A20260064229.law extRefs_A20260064229_0 = expectedExtFaults_A20260064229_0 := by decide +kernel

def extRefs_A20260068029_0 : List ExtParaRef := [⟨"§ 6", "A20260068029", "64 a", 0⟩]
def expectedExtFaults_A20260068029_0 : List ParaFault := []
theorem ext_verified_A20260068029_0 : checkExtParaRefsTo DkLaw.D.A20260068029.law extRefs_A20260068029_0 = expectedExtFaults_A20260068029_0 := by decide +kernel

def extRefs_A20260087029_0 : List ExtParaRef := [⟨"§ 11, stk. 2", "A20260087029", "50", 2⟩]
def expectedExtFaults_A20260087029_0 : List ParaFault := []
theorem ext_verified_A20260087029_0 : checkExtParaRefsTo DkLaw.D.A20260087029.law extRefs_A20260087029_0 = expectedExtFaults_A20260087029_0 := by decide +kernel

def extRefs_A20260102429_0 : List ExtParaRef := [⟨"§ 4 a, stk. 1", "A20260102429", "2", 1⟩, ⟨"§ 4 a, stk. 3", "A20260102429", "2", 1⟩, ⟨"§ 4 b, stk. 1", "A20260102429", "2", 1⟩, ⟨"§ 4 b, stk. 2", "A20260102429", "2", 1⟩, ⟨"§ 4 c, stk. 1", "A20260102429", "2 b", 1⟩, ⟨"§ 4 d, stk. 1", "A20260102429", "2", 1⟩, ⟨"§ 4 d, stk. 2", "A20260102429", "2", 1⟩, ⟨"§ 4 d, stk. 3", "A20260102429", "2 b", 1⟩]
def expectedExtFaults_A20260102429_0 : List ParaFault := []
theorem ext_verified_A20260102429_0 : checkExtParaRefsTo DkLaw.D.A20260102429.law extRefs_A20260102429_0 = expectedExtFaults_A20260102429_0 := by decide +kernel

end DkLaw.C.A20250060329
