import DkLaw.Basic
import DkLaw.D.A20250129429
import DkLaw.D.A20260020729
import DkLaw.D.A20260038729
import DkLaw.D.A20260038829
import DkLaw.D.A20260064229
import DkLaw.D.A20260068029
import DkLaw.D.A20260087029

namespace DkLaw.C.A20260070029
open DkLaw

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 41 b, stk. 2", "A20250129429", "152", 0⟩, ⟨"§ 41 b, stk. 2", "A20250129429", "152 e", 0⟩, ⟨"§ 41 b, stk. 2", "A20250129429", "152 f", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20260020729_0 : List ExtParaRef := [⟨"§ 1, stk. 3", "A20260020729", "61 a", 1⟩, ⟨"§ 1, stk. 4", "A20260020729", "61 a", 1⟩]
def expectedExtFaults_A20260020729_0 : List ParaFault := []
theorem ext_verified_A20260020729_0 : checkExtParaRefsTo DkLaw.D.A20260020729.law extRefs_A20260020729_0 = expectedExtFaults_A20260020729_0 := by decide +kernel

def extRefs_A20260038729_0 : List ExtParaRef := [⟨"§ 3, stk. 5", "A20260038729", "4", 1⟩]
def expectedExtFaults_A20260038729_0 : List ParaFault := []
theorem ext_verified_A20260038729_0 : checkExtParaRefsTo DkLaw.D.A20260038729.law extRefs_A20260038729_0 = expectedExtFaults_A20260038729_0 := by decide +kernel

def extRefs_A20260038829_0 : List ExtParaRef := [⟨"§ 5 b, stk. 2", "A20260038829", "2 c", 0⟩]
def expectedExtFaults_A20260038829_0 : List ParaFault := []
theorem ext_verified_A20260038829_0 : checkExtParaRefsTo DkLaw.D.A20260038829.law extRefs_A20260038829_0 = expectedExtFaults_A20260038829_0 := by decide +kernel

def extRefs_A20260064229_0 : List ExtParaRef := [⟨"§ 34, stk. 3", "A20260064229", "85", 1⟩]
def expectedExtFaults_A20260064229_0 : List ParaFault := []
theorem ext_verified_A20260064229_0 : checkExtParaRefsTo DkLaw.D.A20260064229.law extRefs_A20260064229_0 = expectedExtFaults_A20260064229_0 := by decide +kernel

def extRefs_A20260068029_0 : List ExtParaRef := [⟨"§ 30", "A20260068029", "9 a", 1⟩, ⟨"§ 30", "A20260068029", "9 a", 2⟩, ⟨"§ 30", "A20260068029", "9 a", 4⟩, ⟨"§ 30", "A20260068029", "9 a", 6⟩, ⟨"§ 30", "A20260068029", "9 c", 2⟩, ⟨"§ 30", "A20260068029", "9 c", 4⟩, ⟨"§ 30", "A20260068029", "9 c", 5⟩, ⟨"§ 30", "A20260068029", "9 c", 6⟩, ⟨"§ 30", "A20260068029", "9 c", 12⟩]
def expectedExtFaults_A20260068029_0 : List ParaFault := []
theorem ext_verified_A20260068029_0 : checkExtParaRefsTo DkLaw.D.A20260068029.law extRefs_A20260068029_0 = expectedExtFaults_A20260068029_0 := by decide +kernel

def extRefs_A20260087029_0 : List ExtParaRef := [⟨"§ 1, stk. 3", "A20260087029", "11 a", 0⟩, ⟨"§ 1, stk. 4", "A20260087029", "5", 6⟩, ⟨"§ 1, stk. 5", "A20260087029", "19 c", 2⟩, ⟨"§ 1, stk. 5", "A20260087029", "19 c", 3⟩, ⟨"§ 1, stk. 5", "A20260087029", "19 c", 5⟩, ⟨"§ 1, stk. 5", "A20260087029", "19 c", 6⟩, ⟨"§ 1, stk. 5", "A20260087029", "19 c", 4⟩, ⟨"§ 1, stk. 5", "A20260087029", "19 f", 0⟩, ⟨"§ 3, stk. 1", "A20260087029", "3", 2⟩, ⟨"§ 3, stk. 1", "A20260087029", "3 a", 0⟩, ⟨"§ 3 a, stk. 1", "A20260087029", "3", 2⟩, ⟨"§ 3 a, stk. 1", "A20260087029", "3 a", 0⟩, ⟨"§ 3 a, stk. 1", "A20260087029", "3", 1⟩, ⟨"§ 7, stk. 2", "A20260087029", "22", 8⟩, ⟨"§ 7, stk. 2", "A20260087029", "22", 9⟩, ⟨"§ 7, stk. 2", "A20260087029", "22", 10⟩, ⟨"§ 8 a, stk. 3", "A20260087029", "14", 1⟩, ⟨"§ 8 a, stk. 5", "A20260087029", "14", 1⟩, ⟨"§ 35, stk. 3", "A20260087029", "33", 2⟩, ⟨"§ 36 g, stk. 1", "A20260087029", "22", 1⟩]
def expectedExtFaults_A20260087029_0 : List ParaFault := []
theorem ext_verified_A20260087029_0 : checkExtParaRefsTo DkLaw.D.A20260087029.law extRefs_A20260087029_0 = expectedExtFaults_A20260087029_0 := by decide +kernel

end DkLaw.C.A20260070029
