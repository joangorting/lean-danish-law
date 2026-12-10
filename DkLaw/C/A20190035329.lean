import DkLaw.Basic
import DkLaw.D.A20190013229
import DkLaw.D.A20210128429
import DkLaw.D.A20240001229
import DkLaw.D.A20240046029
import DkLaw.D.A20240116229
import DkLaw.D.A20250117629
import DkLaw.D.A20250122829
import DkLaw.D.A20250129429
import DkLaw.D.A20250129829
import DkLaw.D.A20260084929
import DkLaw.D.A20260098429

namespace DkLaw.C.A20190035329
open DkLaw

def extRefs_A20190013229_0 : List ExtParaRef := [⟨"§ 12, stk. 1", "A20190013229", "6", 3⟩]
def expectedExtFaults_A20190013229_0 : List ParaFault := []
theorem ext_verified_A20190013229_0 : checkExtParaRefsTo DkLaw.D.A20190013229.law extRefs_A20190013229_0 = expectedExtFaults_A20190013229_0 := by decide +kernel

def extRefs_A20210128429_0 : List ExtParaRef := [⟨"§ 12, stk. 2", "A20210128429", "13", 1⟩, ⟨"§ 12, stk. 2", "A20210128429", "13", 2⟩, ⟨"§ 12 a, stk. 2", "A20210128429", "8 a", 0⟩]
def expectedExtFaults_A20210128429_0 : List ParaFault := []
theorem ext_verified_A20210128429_0 : checkExtParaRefsTo DkLaw.D.A20210128429.law extRefs_A20210128429_0 = expectedExtFaults_A20210128429_0 := by decide +kernel

def extRefs_A20240001229_0 : List ExtParaRef := [⟨"§ 3, stk. 3", "A20240001229", "2", 0⟩, ⟨"§ 5, stk. 1", "A20240001229", "2", 0⟩, ⟨"§ 10, stk. 1", "A20240001229", "5", 0⟩, ⟨"§ 10, stk. 1", "A20240001229", "2", 0⟩, ⟨"§ 10, stk. 2", "A20240001229", "5", 0⟩, ⟨"§ 13, stk. 1", "A20240001229", "2", 0⟩]
def expectedExtFaults_A20240001229_0 : List ParaFault := []
theorem ext_verified_A20240001229_0 : checkExtParaRefsTo DkLaw.D.A20240001229.law extRefs_A20240001229_0 = expectedExtFaults_A20240001229_0 := by decide +kernel

def extRefs_A20240046029_0 : List ExtParaRef := [⟨"§ 9, stk. 1", "A20240046029", "25 a", 0⟩, ⟨"§ 9, stk. 1", "A20240046029", "25 a", 7⟩, ⟨"§ 9, stk. 1", "A20240046029", "25 a", 8⟩]
def expectedExtFaults_A20240046029_0 : List ParaFault := []
theorem ext_verified_A20240046029_0 : checkExtParaRefsTo DkLaw.D.A20240046029.law extRefs_A20240046029_0 = expectedExtFaults_A20240046029_0 := by decide +kernel

def extRefs_A20240116229_0 : List ExtParaRef := [⟨"§ 1, stk. 3", "A20240116229", "6", 0⟩, ⟨"§ 5, stk. 1", "A20240116229", "144", 0⟩, ⟨"§ 5, stk. 2", "A20240116229", "144", 0⟩, ⟨"§ 13, stk. 1", "A20240116229", "144", 0⟩, ⟨"§ 13, stk. 2", "A20240116229", "144", 0⟩, ⟨"§ 15, stk. 1", "A20240116229", "125", 2⟩]
def expectedExtFaults_A20240116229_0 : List ParaFault := []
theorem ext_verified_A20240116229_0 : checkExtParaRefsTo DkLaw.D.A20240116229.law extRefs_A20240116229_0 = expectedExtFaults_A20240116229_0 := by decide +kernel

def extRefs_A20250117629_0 : List ExtParaRef := [⟨"§ 12, stk. 1", "A20250117629", "32", 3⟩]
def expectedExtFaults_A20250117629_0 : List ParaFault := []
theorem ext_verified_A20250117629_0 : checkExtParaRefsTo DkLaw.D.A20250117629.law extRefs_A20250117629_0 = expectedExtFaults_A20250117629_0 := by decide +kernel

def extRefs_A20250122829_0 : List ExtParaRef := [⟨"§ 15, stk. 4", "A20250122829", "11", 1⟩, ⟨"§ 15, stk. 4", "A20250122829", "35 a", 2⟩]
def expectedExtFaults_A20250122829_0 : List ParaFault := []
theorem ext_verified_A20250122829_0 : checkExtParaRefsTo DkLaw.D.A20250122829.law extRefs_A20250122829_0 = expectedExtFaults_A20250122829_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 18, stk. 2", "A20250129429", "289", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 19, stk. 1", "A20250129829", "752", 1⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_A20260084929_0 : List ExtParaRef := [⟨"§ 12, stk. 1", "A20260084929", "13 a", 2⟩, ⟨"§ 12, stk. 1", "A20260084929", "13 a", 3⟩]
def expectedExtFaults_A20260084929_0 : List ParaFault := []
theorem ext_verified_A20260084929_0 : checkExtParaRefsTo DkLaw.D.A20260084929.law extRefs_A20260084929_0 = expectedExtFaults_A20260084929_0 := by decide +kernel

def extRefs_A20260098429_0 : List ExtParaRef := [⟨"§ 2", "A20260098429", "1", 1⟩, ⟨"§ 2", "A20260098429", "2", 1⟩, ⟨"§ 4, stk. 2", "A20260098429", "12", 0⟩, ⟨"§ 4, stk. 3", "A20260098429", "31", 0⟩, ⟨"§ 4, stk. 3", "A20260098429", "31", 6⟩, ⟨"§ 4, stk. 3", "A20260098429", "31 a", 0⟩, ⟨"§ 4, stk. 3", "A20260098429", "31 a", 4⟩]
def expectedExtFaults_A20260098429_0 : List ParaFault := []
theorem ext_verified_A20260098429_0 : checkExtParaRefsTo DkLaw.D.A20260098429.law extRefs_A20260098429_0 = expectedExtFaults_A20260098429_0 := by decide +kernel

end DkLaw.C.A20190035329
