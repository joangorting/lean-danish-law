import DkLaw.Basic
import DkLaw.D.A19220014930
import DkLaw.D.A20210128429
import DkLaw.D.A20210183629
import DkLaw.D.A20230118129
import DkLaw.D.A20240046029
import DkLaw.D.A20240124329
import DkLaw.D.A20250150029
import DkLaw.D.A20260097629

namespace DkLaw.C.A20200012129
open DkLaw

def extRefs_A19220014930_0 : List ExtParaRef := [⟨"§ 2, stk. 2", "A19220014930", "4", 0⟩]
def expectedExtFaults_A19220014930_0 : List ParaFault := []
theorem ext_verified_A19220014930_0 : checkExtParaRefsTo DkLaw.D.A19220014930.law extRefs_A19220014930_0 = expectedExtFaults_A19220014930_0 := by decide +kernel

def extRefs_A20210128429_0 : List ExtParaRef := [⟨"§ 4, stk. 1", "A20210128429", "3", 0⟩, ⟨"§ 4, stk. 3", "A20210128429", "13", 3⟩, ⟨"§ 4, stk. 3", "A20210128429", "13", 4⟩]
def expectedExtFaults_A20210128429_0 : List ParaFault := []
theorem ext_verified_A20210128429_0 : checkExtParaRefsTo DkLaw.D.A20210128429.law extRefs_A20210128429_0 = expectedExtFaults_A20210128429_0 := by decide +kernel

def extRefs_A20210183629_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A20210183629", "5", 1⟩, ⟨"§ 5, stk. 1", "A20210183629", "11", 3⟩, ⟨"§ 5, stk. 2", "A20210183629", "23 a", 0⟩]
def expectedExtFaults_A20210183629_0 : List ParaFault := []
theorem ext_verified_A20210183629_0 : checkExtParaRefsTo DkLaw.D.A20210183629.law extRefs_A20210183629_0 = expectedExtFaults_A20210183629_0 := by decide +kernel

def extRefs_A20230118129_0 : List ExtParaRef := [⟨"§ 3", "A20230118129", "5", 0⟩, ⟨"§ 3", "A20230118129", "8", 0⟩]
def expectedExtFaults_A20230118129_0 : List ParaFault := []
theorem ext_verified_A20230118129_0 : checkExtParaRefsTo DkLaw.D.A20230118129.law extRefs_A20230118129_0 = expectedExtFaults_A20230118129_0 := by decide +kernel

def extRefs_A20240046029_0 : List ExtParaRef := [⟨"§ 6, stk. 2", "A20240046029", "60", 1⟩]
def expectedExtFaults_A20240046029_0 : List ParaFault := []
theorem ext_verified_A20240046029_0 : checkExtParaRefsTo DkLaw.D.A20240046029.law extRefs_A20240046029_0 = expectedExtFaults_A20240046029_0 := by decide +kernel

def extRefs_A20240124329_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20240124329", "19", 0⟩, ⟨"§ 2, stk. 1", "A20240124329", "21 a", 1⟩, ⟨"§ 2, stk. 1", "A20240124329", "14 b", 1⟩, ⟨"§ 2, stk. 3", "A20240124329", "52", 0⟩, ⟨"§ 4, stk. 2", "A20240124329", "18", 0⟩, ⟨"§ 4, stk. 3", "A20240124329", "18", 0⟩]
def expectedExtFaults_A20240124329_0 : List ParaFault := []
theorem ext_verified_A20240124329_0 : checkExtParaRefsTo DkLaw.D.A20240124329.law extRefs_A20240124329_0 = expectedExtFaults_A20240124329_0 := by decide +kernel

def extRefs_A20250150029_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20250150029", "16 a", 5⟩, ⟨"§ 2, stk. 2", "A20250150029", "16", 3⟩, ⟨"§ 2, stk. 2", "A20250150029", "16", 5⟩, ⟨"§ 2, stk. 2", "A20250150029", "16", 6⟩, ⟨"§ 2, stk. 2", "A20250150029", "16", 9⟩, ⟨"§ 2, stk. 2", "A20250150029", "16", 0⟩, ⟨"§ 2, stk. 2", "A20250150029", "28", 1⟩, ⟨"§ 2, stk. 2", "A20250150029", "28", 2⟩]
def expectedExtFaults_A20250150029_0 : List ParaFault := []
theorem ext_verified_A20250150029_0 : checkExtParaRefsTo DkLaw.D.A20250150029.law extRefs_A20250150029_0 = expectedExtFaults_A20250150029_0 := by decide +kernel

def extRefs_A20260097629_0 : List ExtParaRef := [⟨"§ 3", "A20260097629", "17 s", 0⟩]
def expectedExtFaults_A20260097629_0 : List ParaFault := []
theorem ext_verified_A20260097629_0 : checkExtParaRefsTo DkLaw.D.A20260097629.law extRefs_A20260097629_0 = expectedExtFaults_A20260097629_0 := by decide +kernel

end DkLaw.C.A20200012129
