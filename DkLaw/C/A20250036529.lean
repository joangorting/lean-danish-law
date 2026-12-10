import DkLaw.Basic
import DkLaw.D.A20240104029
import DkLaw.D.A20240114929
import DkLaw.D.A20250060429
import DkLaw.D.A20250122829
import DkLaw.D.A20250124329
import DkLaw.D.A20250129429
import DkLaw.D.A20250150029
import DkLaw.D.A20260054429
import DkLaw.D.A20260098429

namespace DkLaw.C.A20250036529
open DkLaw

def extRefs_A20240104029_0 : List ExtParaRef := [⟨"§ 12, stk. 2", "A20240104029", "5", 0⟩, ⟨"§ 12, stk. 2", "A20240104029", "8", 1⟩, ⟨"§ 12, stk. 2", "A20240104029", "12", 1⟩, ⟨"§ 12, stk. 3", "A20240104029", "8", 2⟩, ⟨"§ 12, stk. 3", "A20240104029", "8", 4⟩, ⟨"§ 12, stk. 3", "A20240104029", "12", 1⟩]
def expectedExtFaults_A20240104029_0 : List ParaFault := []
theorem ext_verified_A20240104029_0 : checkExtParaRefsTo DkLaw.D.A20240104029.law extRefs_A20240104029_0 = expectedExtFaults_A20240104029_0 := by decide +kernel

def extRefs_A20240114929_0 : List ExtParaRef := [⟨"§ 9", "A20240114929", "52 a", 1⟩]
def expectedExtFaults_A20240114929_0 : List ParaFault := []
theorem ext_verified_A20240114929_0 : checkExtParaRefsTo DkLaw.D.A20240114929.law extRefs_A20240114929_0 = expectedExtFaults_A20240114929_0 := by decide +kernel

def extRefs_A20250060429_0 : List ExtParaRef := [⟨"§ 3, stk. 3", "A20250060429", "9", 2⟩]
def expectedExtFaults_A20250060429_0 : List ParaFault := []
theorem ext_verified_A20250060429_0 : checkExtParaRefsTo DkLaw.D.A20250060429.law extRefs_A20250060429_0 = expectedExtFaults_A20250060429_0 := by decide +kernel

def extRefs_A20250122829_0 : List ExtParaRef := [⟨"§ 16, stk. 1", "A20250122829", "31", 0⟩]
def expectedExtFaults_A20250122829_0 : List ParaFault := []
theorem ext_verified_A20250122829_0 : checkExtParaRefsTo DkLaw.D.A20250122829.law extRefs_A20250122829_0 = expectedExtFaults_A20250122829_0 := by decide +kernel

def extRefs_A20250124329_0 : List ExtParaRef := [⟨"§ 9", "A20250124329", "1", 4⟩]
def expectedExtFaults_A20250124329_0 : List ParaFault := []
theorem ext_verified_A20250124329_0 : checkExtParaRefsTo DkLaw.D.A20250124329.law extRefs_A20250124329_0 = expectedExtFaults_A20250124329_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 16, stk. 5", "A20250129429", "152", 0⟩, ⟨"§ 16, stk. 5", "A20250129429", "152 a", 0⟩, ⟨"§ 16, stk. 5", "A20250129429", "152 c", 0⟩, ⟨"§ 16, stk. 5", "A20250129429", "152 f", 0⟩, ⟨"§ 25, stk. 3", "A20250129429", "289", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20250150029_0 : List ExtParaRef := [⟨"§ 4, stk. 1", "A20250150029", "2", 0⟩, ⟨"§ 4, stk. 2", "A20250150029", "2", 0⟩, ⟨"§ 8", "A20250150029", "2", 0⟩]
def expectedExtFaults_A20250150029_0 : List ParaFault := []
theorem ext_verified_A20250150029_0 : checkExtParaRefsTo DkLaw.D.A20250150029.law extRefs_A20250150029_0 = expectedExtFaults_A20250150029_0 := by decide +kernel

def extRefs_A20260054429_0 : List ExtParaRef := [⟨"§ 9", "A20260054429", "75", 3⟩]
def expectedExtFaults_A20260054429_0 : List ParaFault := []
theorem ext_verified_A20260054429_0 : checkExtParaRefsTo DkLaw.D.A20260054429.law extRefs_A20260054429_0 = expectedExtFaults_A20260054429_0 := by decide +kernel

def extRefs_A20260098429_0 : List ExtParaRef := [⟨"§ 7, stk. 1", "A20260098429", "31 c", 0⟩]
def expectedExtFaults_A20260098429_0 : List ParaFault := []
theorem ext_verified_A20260098429_0 : checkExtParaRefsTo DkLaw.D.A20260098429.law extRefs_A20260098429_0 = expectedExtFaults_A20260098429_0 := by decide +kernel

end DkLaw.C.A20250036529
