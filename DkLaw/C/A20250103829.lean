import DkLaw.Basic
import DkLaw.D.A20260020729
import DkLaw.D.A20260064229
import DkLaw.D.A20260079329
import DkLaw.D.A20260087029
import DkLaw.D.A20260094029
import DkLaw.D.A20260095329

namespace DkLaw.C.A20250103829
open DkLaw

def extRefs_A20260020729_0 : List ExtParaRef := [⟨"§ 20, stk. 3", "A20260020729", "61 a", 0⟩, ⟨"§ 23, stk. 4", "A20260020729", "61 a", 0⟩, ⟨"§ 26 a, stk. 1", "A20260020729", "61 a", 0⟩, ⟨"§ 26 a, stk. 2", "A20260020729", "61 a", 0⟩, ⟨"§ 26 a, stk. 3", "A20260020729", "61 a", 0⟩, ⟨"§ 26 b, stk. 1", "A20260020729", "61 a", 0⟩, ⟨"§ 26 c, stk. 1", "A20260020729", "61 a", 0⟩, ⟨"§ 44 a, stk. 1", "A20260020729", "61 a", 0⟩]
def expectedExtFaults_A20260020729_0 : List ParaFault := []
theorem ext_verified_A20260020729_0 : checkExtParaRefsTo DkLaw.D.A20260020729.law extRefs_A20260020729_0 = expectedExtFaults_A20260020729_0 := by decide +kernel

def extRefs_A20260064229_0 : List ExtParaRef := [⟨"§ 3, stk. 3", "A20260064229", "15", 1⟩, ⟨"§ 3 a, stk. 2", "A20260064229", "15", 1⟩, ⟨"§ 84, stk. 1", "A20260064229", "32", 0⟩, ⟨"§ 91", "A20260064229", "32", 0⟩]
def expectedExtFaults_A20260064229_0 : List ParaFault := []
theorem ext_verified_A20260064229_0 : checkExtParaRefsTo DkLaw.D.A20260064229.law extRefs_A20260064229_0 = expectedExtFaults_A20260064229_0 := by decide +kernel

def extRefs_A20260079329_0 : List ExtParaRef := [⟨"§ 87, stk. 1", "A20260079329", "13", 10⟩, ⟨"§ 87, stk. 1", "A20260079329", "26", 4⟩]
def expectedExtFaults_A20260079329_0 : List ParaFault := []
theorem ext_verified_A20260079329_0 : checkExtParaRefsTo DkLaw.D.A20260079329.law extRefs_A20260079329_0 = expectedExtFaults_A20260079329_0 := by decide +kernel

def extRefs_A20260087029_0 : List ExtParaRef := [⟨"§ 14, stk. 1", "A20260087029", "24 a", 0⟩, ⟨"§ 29 a, stk. 1", "A20260087029", "34", 1⟩, ⟨"§ 29 a, stk. 1", "A20260087029", "34", 2⟩, ⟨"§ 45 a", "A20260087029", "11", 2⟩, ⟨"§ 48, stk. 1", "A20260087029", "24 a", 0⟩]
def expectedExtFaults_A20260087029_0 : List ParaFault := []
theorem ext_verified_A20260087029_0 : checkExtParaRefsTo DkLaw.D.A20260087029.law extRefs_A20260087029_0 = expectedExtFaults_A20260087029_0 := by decide +kernel

def extRefs_A20260094029_0 : List ExtParaRef := [⟨"§ 93, stk. 2", "A20260094029", "18 a", 7⟩]
def expectedExtFaults_A20260094029_0 : List ParaFault := []
theorem ext_verified_A20260094029_0 : checkExtParaRefsTo DkLaw.D.A20260094029.law extRefs_A20260094029_0 = expectedExtFaults_A20260094029_0 := by decide +kernel

def extRefs_A20260095329_0 : List ExtParaRef := [⟨"§ 99, stk. 1", "A20260095329", "7", 0⟩, ⟨"§ 99, stk. 1", "A20260095329", "8", 0⟩, ⟨"§ 99, stk. 1", "A20260095329", "9 b", 0⟩, ⟨"§ 99, stk. 1", "A20260095329", "9 c", 1⟩, ⟨"§ 99, stk. 1", "A20260095329", "9", 1⟩, ⟨"§ 99, stk. 1", "A20260095329", "9 c", 0⟩, ⟨"§ 99, stk. 1", "A20260095329", "9 e", 0⟩]
def expectedExtFaults_A20260095329_0 : List ParaFault := []
theorem ext_verified_A20260095329_0 : checkExtParaRefsTo DkLaw.D.A20260095329.law extRefs_A20260095329_0 = expectedExtFaults_A20260095329_0 := by decide +kernel

end DkLaw.C.A20250103829
