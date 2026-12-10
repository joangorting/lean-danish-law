import DkLaw.Basic
import DkLaw.D.A20190077229
import DkLaw.D.A20250129429
import DkLaw.D.A20250129829
import DkLaw.D.A20260064129
import DkLaw.D.A20260064229
import DkLaw.D.A20260066929

namespace DkLaw.C.A20260066229
open DkLaw

def extRefs_A20190077229_0 : List ExtParaRef := [⟨"§ 7, stk. 1", "A20190077229", "2", 1⟩, ⟨"§ 7, stk. 1", "A20190077229", "3 b", 1⟩, ⟨"§ 7, stk. 1", "A20190077229", "14", 1⟩, ⟨"§ 7, stk. 1", "A20190077229", "14", 3⟩, ⟨"§ 7, stk. 1", "A20190077229", "14", 6⟩, ⟨"§ 7, stk. 1", "A20190077229", "19", 0⟩, ⟨"§ 7, stk. 1", "A20190077229", "1 a", 0⟩]
def expectedExtFaults_A20190077229_0 : List ParaFault := []
theorem ext_verified_A20190077229_0 : checkExtParaRefsTo DkLaw.D.A20190077229.law extRefs_A20190077229_0 = expectedExtFaults_A20190077229_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 4 a, stk. 1", "A20250129429", "68", 0⟩, ⟨"§ 4 a, stk. 1", "A20250129429", "69", 0⟩, ⟨"§ 4 a, stk. 1", "A20250129429", "70", 0⟩, ⟨"§ 4 a, stk. 1", "A20250129429", "101 a", 0⟩, ⟨"§ 4 a, stk. 1", "A20250129429", "114", 0⟩, ⟨"§ 4 a, stk. 1", "A20250129429", "114 j", 0⟩, ⟨"§ 4 a, stk. 1", "A20250129429", "136", 2⟩, ⟨"§ 4 a, stk. 1", "A20250129429", "136", 3⟩, ⟨"§ 4 a, stk. 1", "A20250129429", "210", 0⟩, ⟨"§ 4 a, stk. 1", "A20250129429", "228", 0⟩, ⟨"§ 4 a, stk. 1", "A20250129429", "237", 0⟩, ⟨"§ 4 a, stk. 1", "A20250129429", "244", 2⟩, ⟨"§ 4 a, stk. 1", "A20250129429", "245", 0⟩, ⟨"§ 4 a, stk. 1", "A20250129429", "246", 0⟩, ⟨"§ 4 a, stk. 1", "A20250129429", "262 a", 0⟩, ⟨"§ 4 a, stk. 2", "A20250129429", "68", 0⟩, ⟨"§ 4 a, stk. 2", "A20250129429", "69", 0⟩, ⟨"§ 4 a, stk. 2", "A20250129429", "70", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 7, stk. 2", "A20250129829", "448 g", 0⟩, ⟨"§ 21 a", "A20250129829", "456 q", 4⟩, ⟨"§ 32 a", "A20250129829", "456 r", 4⟩, ⟨"§ 46", "A20250129829", "448 g", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 29 b", "A20260064129", "109", 0⟩, ⟨"§ 29 b", "A20260064129", "110", 0⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := []
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

def extRefs_A20260064229_0 : List ExtParaRef := [⟨"§ 24", "A20260064229", "20", 0⟩]
def expectedExtFaults_A20260064229_0 : List ParaFault := []
theorem ext_verified_A20260064229_0 : checkExtParaRefsTo DkLaw.D.A20260064229.law extRefs_A20260064229_0 = expectedExtFaults_A20260064229_0 := by decide +kernel

def extRefs_A20260066929_0 : List ExtParaRef := [⟨"§ 7 a, stk. 3", "A20260066929", "5 a", 1⟩, ⟨"§ 7 a, stk. 4", "A20260066929", "1", 0⟩, ⟨"§ 7 a, stk. 5", "A20260066929", "32 a", 0⟩, ⟨"§ 20 a, stk. 2", "A20260066929", "32 a", 0⟩, ⟨"§ 23, stk. 4", "A20260066929", "32 a", 0⟩]
def expectedExtFaults_A20260066929_0 : List ParaFault := []
theorem ext_verified_A20260066929_0 : checkExtParaRefsTo DkLaw.D.A20260066929.law extRefs_A20260066929_0 = expectedExtFaults_A20260066929_0 := by decide +kernel

end DkLaw.C.A20260066229
