import DkLaw.Basic
import DkLaw.D.A20190028029
import DkLaw.D.A20210128429
import DkLaw.D.A20250129429
import DkLaw.D.A20260038729
import DkLaw.D.A20260044029
import DkLaw.D.A20260068029
import DkLaw.D.A20260070029
import DkLaw.D.A20260087029

namespace DkLaw.C.A20260047029
open DkLaw

def extRefs_A20190028029_0 : List ExtParaRef := [⟨"§ 12 b, stk. 1", "A20190028029", "10", 4⟩, ⟨"§ 55", "A20190028029", "5", 1⟩]
def expectedExtFaults_A20190028029_0 : List ParaFault := []
theorem ext_verified_A20190028029_0 : checkExtParaRefsTo DkLaw.D.A20190028029.law extRefs_A20190028029_0 = expectedExtFaults_A20190028029_0 := by decide +kernel

def extRefs_A20210128429_0 : List ExtParaRef := [⟨"§ 32, stk. 1", "A20210128429", "7", 0⟩, ⟨"§ 32, stk. 1", "A20210128429", "8 a", 2⟩]
def expectedExtFaults_A20210128429_0 : List ParaFault := []
theorem ext_verified_A20210128429_0 : checkExtParaRefsTo DkLaw.D.A20210128429.law extRefs_A20210128429_0 = expectedExtFaults_A20210128429_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 52 c, stk. 2", "A20250129429", "152", 0⟩, ⟨"§ 52 c, stk. 2", "A20250129429", "152 e", 0⟩, ⟨"§ 52 c, stk. 2", "A20250129429", "152 f", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20260038729_0 : List ExtParaRef := [⟨"§ 2, stk. 10", "A20260038729", "4", 2⟩]
def expectedExtFaults_A20260038729_0 : List ParaFault := []
theorem ext_verified_A20260038729_0 : checkExtParaRefsTo DkLaw.D.A20260038729.law extRefs_A20260038729_0 = expectedExtFaults_A20260038729_0 := by decide +kernel

def extRefs_A20260044029_0 : List ExtParaRef := [⟨"§ 51 b", "A20260044029", "33 a", 0⟩]
def expectedExtFaults_A20260044029_0 : List ParaFault := []
theorem ext_verified_A20260044029_0 : checkExtParaRefsTo DkLaw.D.A20260044029.law extRefs_A20260044029_0 = expectedExtFaults_A20260044029_0 := by decide +kernel

def extRefs_A20260068029_0 : List ExtParaRef := [⟨"§ 44", "A20260068029", "9 a", 1⟩, ⟨"§ 44", "A20260068029", "9 a", 2⟩, ⟨"§ 44", "A20260068029", "9 a", 4⟩, ⟨"§ 44", "A20260068029", "9 a", 6⟩, ⟨"§ 44", "A20260068029", "9 c", 2⟩, ⟨"§ 44", "A20260068029", "9 c", 4⟩, ⟨"§ 44", "A20260068029", "9 c", 5⟩, ⟨"§ 44", "A20260068029", "9 c", 6⟩, ⟨"§ 44", "A20260068029", "9 c", 12⟩]
def expectedExtFaults_A20260068029_0 : List ParaFault := []
theorem ext_verified_A20260068029_0 : checkExtParaRefsTo DkLaw.D.A20260068029.law extRefs_A20260068029_0 = expectedExtFaults_A20260068029_0 := by decide +kernel

def extRefs_A20260070029_0 : List ExtParaRef := [⟨"§ 3 b, stk. 1", "A20260070029", "3", 1⟩]
def expectedExtFaults_A20260070029_0 : List ParaFault := []
theorem ext_verified_A20260070029_0 : checkExtParaRefsTo DkLaw.D.A20260070029.law extRefs_A20260070029_0 = expectedExtFaults_A20260070029_0 := by decide +kernel

def extRefs_A20260087029_0 : List ExtParaRef := [⟨"§ 2, stk. 4", "A20260087029", "19 c", 2⟩, ⟨"§ 2, stk. 4", "A20260087029", "19 c", 3⟩, ⟨"§ 2, stk. 4", "A20260087029", "19 c", 5⟩, ⟨"§ 2, stk. 4", "A20260087029", "19 c", 6⟩, ⟨"§ 2, stk. 4", "A20260087029", "19 c", 4⟩, ⟨"§ 2, stk. 4", "A20260087029", "19 f", 0⟩, ⟨"§ 3, stk. 1", "A20260087029", "3", 2⟩, ⟨"§ 3 a", "A20260087029", "3 a", 0⟩, ⟨"§ 3 b, stk. 1", "A20260087029", "3", 2⟩, ⟨"§ 3 b, stk. 1", "A20260087029", "3 a", 0⟩, ⟨"§ 5 a, stk. 2", "A20260087029", "14", 1⟩, ⟨"§ 5 a, stk. 3", "A20260087029", "14", 1⟩, ⟨"§ 9, stk. 2", "A20260087029", "22", 8⟩, ⟨"§ 9, stk. 2", "A20260087029", "22", 9⟩, ⟨"§ 9, stk. 2", "A20260087029", "22", 10⟩, ⟨"§ 29 b, stk. 4", "A20260087029", "22", 1⟩]
def expectedExtFaults_A20260087029_0 : List ParaFault := []
theorem ext_verified_A20260087029_0 : checkExtParaRefsTo DkLaw.D.A20260087029.law extRefs_A20260087029_0 = expectedExtFaults_A20260087029_0 := by decide +kernel

end DkLaw.C.A20260047029
