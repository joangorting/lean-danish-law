import DkLaw.Basic
import DkLaw.D.A19530016930
import DkLaw.D.A20210128429
import DkLaw.D.A20240104029
import DkLaw.D.A20250105029
import DkLaw.D.A20250116429
import DkLaw.D.A20250122829
import DkLaw.D.A20250129429
import DkLaw.D.A20250150029

namespace DkLaw.C.A20250037029
open DkLaw

def extRefs_A19530016930_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A19530016930", "11", 0⟩]
def expectedExtFaults_A19530016930_0 : List ParaFault := []
theorem ext_verified_A19530016930_0 : checkExtParaRefsTo DkLaw.D.A19530016930.law extRefs_A19530016930_0 = expectedExtFaults_A19530016930_0 := by decide +kernel

def extRefs_A20210128429_0 : List ExtParaRef := [⟨"§ 4, stk. 8", "A20210128429", "20", 0⟩, ⟨"§ 5, stk. 12", "A20210128429", "20", 0⟩, ⟨"§ 29 b", "A20210128429", "20", 0⟩]
def expectedExtFaults_A20210128429_0 : List ParaFault := []
theorem ext_verified_A20210128429_0 : checkExtParaRefsTo DkLaw.D.A20210128429.law extRefs_A20210128429_0 = expectedExtFaults_A20210128429_0 := by decide +kernel

def extRefs_A20240104029_0 : List ExtParaRef := [⟨"§ 15, stk. 6", "A20240104029", "11", 12⟩]
def expectedExtFaults_A20240104029_0 : List ParaFault := []
theorem ext_verified_A20240104029_0 : checkExtParaRefsTo DkLaw.D.A20240104029.law extRefs_A20240104029_0 = expectedExtFaults_A20240104029_0 := by decide +kernel

def extRefs_A20250105029_0 : List ExtParaRef := [⟨"§ 4, stk. 3", "A20250105029", "3", 2⟩, ⟨"§ 4, stk. 3", "A20250105029", "3", 10⟩, ⟨"§ 4, stk. 3", "A20250105029", "3", 9⟩, ⟨"§ 5, stk. 5", "A20250105029", "3", 2⟩, ⟨"§ 5, stk. 5", "A20250105029", "3", 10⟩, ⟨"§ 5, stk. 5", "A20250105029", "3", 9⟩]
def expectedExtFaults_A20250105029_0 : List ParaFault := []
theorem ext_verified_A20250105029_0 : checkExtParaRefsTo DkLaw.D.A20250105029.law extRefs_A20250105029_0 = expectedExtFaults_A20250105029_0 := by decide +kernel

def extRefs_A20250116429_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20250116429", "16", 0⟩, ⟨"§ 29, stk. 1", "A20250116429", "20 a", 2⟩, ⟨"§ 29 a, stk. 3", "A20250116429", "20 a", 1⟩]
def expectedExtFaults_A20250116429_0 : List ParaFault := []
theorem ext_verified_A20250116429_0 : checkExtParaRefsTo DkLaw.D.A20250116429.law extRefs_A20250116429_0 = expectedExtFaults_A20250116429_0 := by decide +kernel

def extRefs_A20250122829_0 : List ExtParaRef := [⟨"§ 3 b, stk. 9", "A20250122829", "32", 0⟩, ⟨"§ 3 b, stk. 9", "A20250122829", "9 a", 2⟩]
def expectedExtFaults_A20250122829_0 : List ParaFault := [⟨"§ 3 b, stk. 9", "A20250122829 § 9 a", "missing_para"⟩]
theorem ext_verified_A20250122829_0 : checkExtParaRefsTo DkLaw.D.A20250122829.law extRefs_A20250122829_0 = expectedExtFaults_A20250122829_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 27, stk. 3", "A20250129429", "289", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20250150029_0 : List ExtParaRef := [⟨"§ 8, stk. 7", "A20250150029", "2", 1⟩, ⟨"§ 8, stk. 7", "A20250150029", "2", 2⟩, ⟨"§ 8, stk. 7", "A20250150029", "2", 3⟩, ⟨"§ 8, stk. 7", "A20250150029", "2", 4⟩, ⟨"§ 25, stk. 1", "A20250150029", "2", 1⟩, ⟨"§ 25, stk. 1", "A20250150029", "2", 2⟩, ⟨"§ 25, stk. 1", "A20250150029", "2", 3⟩, ⟨"§ 25, stk. 1", "A20250150029", "2", 4⟩, ⟨"§ 25, stk. 2", "A20250150029", "2", 1⟩, ⟨"§ 25, stk. 2", "A20250150029", "2", 2⟩, ⟨"§ 25, stk. 2", "A20250150029", "2", 3⟩, ⟨"§ 25, stk. 2", "A20250150029", "2", 4⟩]
def expectedExtFaults_A20250150029_0 : List ParaFault := []
theorem ext_verified_A20250150029_0 : checkExtParaRefsTo DkLaw.D.A20250150029.law extRefs_A20250150029_0 = expectedExtFaults_A20250150029_0 := by decide +kernel

end DkLaw.C.A20250037029
