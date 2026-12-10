import DkLaw.Basic
import DkLaw.D.A20210272929
import DkLaw.D.A20240001229
import DkLaw.D.A20240020929
import DkLaw.D.A20240104029
import DkLaw.D.A20250122229
import DkLaw.D.A20250129429
import DkLaw.D.A20250150029
import DkLaw.D.A20260098429

namespace DkLaw.C.A20200057230
open DkLaw

def extRefs_A20210272929_0 : List ExtParaRef := [⟨"§ 3", "A20210272929", "6 a", 0⟩, ⟨"§ 4", "A20210272929", "6 b", 0⟩]
def expectedExtFaults_A20210272929_0 : List ParaFault := []
theorem ext_verified_A20210272929_0 : checkExtParaRefsTo DkLaw.D.A20210272929.law extRefs_A20210272929_0 = expectedExtFaults_A20210272929_0 := by decide +kernel

def extRefs_A20240001229_0 : List ExtParaRef := [⟨"§ 8, stk. 2", "A20240001229", "2", 0⟩, ⟨"§ 8, stk. 4", "A20240001229", "2", 0⟩]
def expectedExtFaults_A20240001229_0 : List ParaFault := []
theorem ext_verified_A20240001229_0 : checkExtParaRefsTo DkLaw.D.A20240001229.law extRefs_A20240001229_0 = expectedExtFaults_A20240001229_0 := by decide +kernel

def extRefs_A20240020929_0 : List ExtParaRef := [⟨"§ 1", "A20240020929", "57", 3⟩, ⟨"§ 2", "A20240020929", "57", 4⟩]
def expectedExtFaults_A20240020929_0 : List ParaFault := []
theorem ext_verified_A20240020929_0 : checkExtParaRefsTo DkLaw.D.A20240020929.law extRefs_A20240020929_0 = expectedExtFaults_A20240020929_0 := by decide +kernel

def extRefs_A20240104029_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A20240104029", "11", 0⟩, ⟨"§ 5, stk. 1", "A20240104029", "4", 1⟩, ⟨"§ 7, stk. 4", "A20240104029", "16 c", 4⟩, ⟨"§ 7, stk. 4", "A20240104029", "16 c", 6⟩]
def expectedExtFaults_A20240104029_0 : List ParaFault := []
theorem ext_verified_A20240104029_0 : checkExtParaRefsTo DkLaw.D.A20240104029.law extRefs_A20240104029_0 = expectedExtFaults_A20240104029_0 := by decide +kernel

def extRefs_A20250122229_0 : List ExtParaRef := [⟨"§ 8, stk. 1", "A20250122229", "6", 1⟩, ⟨"§ 8, stk. 2", "A20250122229", "6", 1⟩]
def expectedExtFaults_A20250122229_0 : List ParaFault := []
theorem ext_verified_A20250122229_0 : checkExtParaRefsTo DkLaw.D.A20250122229.law extRefs_A20250122229_0 = expectedExtFaults_A20250122229_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A20250129429", "289", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20250150029_0 : List ExtParaRef := [⟨"§ 8, stk. 1", "A20250150029", "8 b", 1⟩, ⟨"§ 8, stk. 1", "A20250150029", "8 x", 1⟩, ⟨"§ 8, stk. 2", "A20250150029", "8 b", 1⟩, ⟨"§ 8, stk. 7", "A20250150029", "8 x", 0⟩]
def expectedExtFaults_A20250150029_0 : List ParaFault := []
theorem ext_verified_A20250150029_0 : checkExtParaRefsTo DkLaw.D.A20250150029.law extRefs_A20250150029_0 = expectedExtFaults_A20250150029_0 := by decide +kernel

def extRefs_A20260098429_0 : List ExtParaRef := [⟨"§ 8, stk. 7", "A20260098429", "29 b", 4⟩, ⟨"§ 8, stk. 7", "A20260098429", "30", 0⟩]
def expectedExtFaults_A20260098429_0 : List ParaFault := []
theorem ext_verified_A20260098429_0 : checkExtParaRefsTo DkLaw.D.A20260098429.law extRefs_A20260098429_0 = expectedExtFaults_A20260098429_0 := by decide +kernel

end DkLaw.C.A20200057230
