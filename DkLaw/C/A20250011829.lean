import DkLaw.Basic
import DkLaw.D.A20260001329
import DkLaw.D.A20260064129
import DkLaw.D.A20260068029
import DkLaw.D.A20260087029

namespace DkLaw.C.A20250011829
open DkLaw

def extRefs_A20260001329_0 : List ExtParaRef := [⟨"§ 6, stk. 3", "A20260001329", "67", 0⟩, ⟨"§ 6 e", "A20260001329", "16", 0⟩]
def expectedExtFaults_A20260001329_0 : List ParaFault := []
theorem ext_verified_A20260001329_0 : checkExtParaRefsTo DkLaw.D.A20260001329.law extRefs_A20260001329_0 = expectedExtFaults_A20260001329_0 := by decide +kernel

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260064129", "107", 0⟩, ⟨"§ 1, stk. 1", "A20260064129", "108", 0⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := []
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

def extRefs_A20260068029_0 : List ExtParaRef := [⟨"§ 4, stk. 4", "A20260068029", "9 a", 1⟩, ⟨"§ 4, stk. 4", "A20260068029", "9 a", 2⟩, ⟨"§ 4, stk. 4", "A20260068029", "9 a", 4⟩, ⟨"§ 4, stk. 4", "A20260068029", "9 a", 6⟩, ⟨"§ 4, stk. 4", "A20260068029", "9 c", 2⟩, ⟨"§ 4, stk. 4", "A20260068029", "9 c", 4⟩, ⟨"§ 4, stk. 4", "A20260068029", "9 c", 5⟩, ⟨"§ 4, stk. 4", "A20260068029", "9 c", 6⟩, ⟨"§ 4, stk. 4", "A20260068029", "9 c", 12⟩]
def expectedExtFaults_A20260068029_0 : List ParaFault := []
theorem ext_verified_A20260068029_0 : checkExtParaRefsTo DkLaw.D.A20260068029.law extRefs_A20260068029_0 = expectedExtFaults_A20260068029_0 := by decide +kernel

def extRefs_A20260087029_0 : List ExtParaRef := [⟨"§ 7 a, stk. 1", "A20260087029", "51 a", 0⟩]
def expectedExtFaults_A20260087029_0 : List ParaFault := []
theorem ext_verified_A20260087029_0 : checkExtParaRefsTo DkLaw.D.A20260087029.law extRefs_A20260087029_0 = expectedExtFaults_A20260087029_0 := by decide +kernel

end DkLaw.C.A20250011829
