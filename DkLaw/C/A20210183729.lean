import DkLaw.Basic
import DkLaw.D.A20240124329
import DkLaw.D.A20250117629
import DkLaw.D.A20250150029
import DkLaw.D.A20260084929
import DkLaw.D.A20260098429

namespace DkLaw.C.A20210183729
open DkLaw

def extRefs_A20240124329_0 : List ExtParaRef := [⟨"§ 16, stk. 3", "A20240124329", "12", 1⟩, ⟨"§ 16, stk. 3", "A20240124329", "15 c", 0⟩]
def expectedExtFaults_A20240124329_0 : List ParaFault := []
theorem ext_verified_A20240124329_0 : checkExtParaRefsTo DkLaw.D.A20240124329.law extRefs_A20240124329_0 = expectedExtFaults_A20240124329_0 := by decide +kernel

def extRefs_A20250117629_0 : List ExtParaRef := [⟨"§ 12, stk. 3", "A20250117629", "4", 0⟩, ⟨"§ 13, stk. 3", "A20250117629", "4", 0⟩, ⟨"§ 20, stk. 5", "A20250117629", "33", 1⟩]
def expectedExtFaults_A20250117629_0 : List ParaFault := []
theorem ext_verified_A20250117629_0 : checkExtParaRefsTo DkLaw.D.A20250117629.law extRefs_A20250117629_0 = expectedExtFaults_A20250117629_0 := by decide +kernel

def extRefs_A20250150029_0 : List ExtParaRef := [⟨"§ 8, stk. 2", "A20250150029", "16 a", 0⟩, ⟨"§ 8, stk. 2", "A20250150029", "16 b", 0⟩, ⟨"§ 9, stk. 2", "A20250150029", "33", 0⟩, ⟨"§ 14 a, stk. 3", "A20250150029", "2", 0⟩]
def expectedExtFaults_A20250150029_0 : List ParaFault := []
theorem ext_verified_A20250150029_0 : checkExtParaRefsTo DkLaw.D.A20250150029.law extRefs_A20250150029_0 = expectedExtFaults_A20250150029_0 := by decide +kernel

def extRefs_A20260084929_0 : List ExtParaRef := [⟨"§ 5", "A20260084929", "44", 1⟩, ⟨"§ 5", "A20260084929", "12", 0⟩, ⟨"§ 5", "A20260084929", "13 a", 1⟩, ⟨"§ 5", "A20260084929", "13 a", 2⟩, ⟨"§ 18", "A20260084929", "38", 0⟩]
def expectedExtFaults_A20260084929_0 : List ParaFault := []
theorem ext_verified_A20260084929_0 : checkExtParaRefsTo DkLaw.D.A20260084929.law extRefs_A20260084929_0 = expectedExtFaults_A20260084929_0 := by decide +kernel

def extRefs_A20260098429_0 : List ExtParaRef := [⟨"§ 14 a, stk. 2", "A20260098429", "2", 1⟩, ⟨"§ 20, stk. 4", "A20260098429", "1", 7⟩]
def expectedExtFaults_A20260098429_0 : List ParaFault := []
theorem ext_verified_A20260098429_0 : checkExtParaRefsTo DkLaw.D.A20260098429.law extRefs_A20260098429_0 = expectedExtFaults_A20260098429_0 := by decide +kernel

end DkLaw.C.A20210183729
