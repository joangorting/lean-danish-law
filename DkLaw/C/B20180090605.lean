import DkLaw.Basic
import DkLaw.D.A19530016930
import DkLaw.D.A19840013130
import DkLaw.D.A20240046029
import DkLaw.D.A20250105429
import DkLaw.D.A20250105929
import DkLaw.D.A20260001329
import DkLaw.D.B20250083905

namespace DkLaw.C.B20180090605
open DkLaw

def extRefs_A19530016930_0 : List ExtParaRef := [⟨"§ 7, stk. 1", "A19530016930", "11", 0⟩]
def expectedExtFaults_A19530016930_0 : List ParaFault := []
theorem ext_verified_A19530016930_0 : checkExtParaRefsTo DkLaw.D.A19530016930.law extRefs_A19530016930_0 = expectedExtFaults_A19530016930_0 := by decide +kernel

def extRefs_A19840013130_0 : List ExtParaRef := [⟨"§ 2, stk. 2", "A19840013130", "2", 2⟩]
def expectedExtFaults_A19840013130_0 : List ParaFault := []
theorem ext_verified_A19840013130_0 : checkExtParaRefsTo DkLaw.D.A19840013130.law extRefs_A19840013130_0 = expectedExtFaults_A19840013130_0 := by decide +kernel

def extRefs_A20240046029_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20240046029", "49 b", 1⟩, ⟨"§ 2, stk. 1", "A20240046029", "49 c", 0⟩, ⟨"§ 2, stk. 1", "A20240046029", "49 d", 4⟩]
def expectedExtFaults_A20240046029_0 : List ParaFault := []
theorem ext_verified_A20240046029_0 : checkExtParaRefsTo DkLaw.D.A20240046029.law extRefs_A20240046029_0 = expectedExtFaults_A20240046029_0 := by decide +kernel

def extRefs_A20250105429_0 : List ExtParaRef := [⟨"§ 3", "A20250105429", "4", 1⟩, ⟨"§ 14, stk. 1", "A20250105429", "7", 4⟩, ⟨"Indledning (hjemmel)", "A20250105429", "4", 2⟩, ⟨"Indledning (hjemmel)", "A20250105429", "4", 6⟩, ⟨"Indledning (hjemmel)", "A20250105429", "7", 5⟩, ⟨"Indledning (hjemmel)", "A20250105429", "9", 0⟩]
def expectedExtFaults_A20250105429_0 : List ParaFault := []
theorem ext_verified_A20250105429_0 : checkExtParaRefsTo DkLaw.D.A20250105429.law extRefs_A20250105429_0 = expectedExtFaults_A20250105429_0 := by decide +kernel

def extRefs_A20250105929_0 : List ExtParaRef := [⟨"§ 1", "A20250105929", "5", 0⟩, ⟨"§ 1", "A20250105929", "6", 0⟩, ⟨"§ 1", "A20250105929", "24", 0⟩, ⟨"§ 1", "A20250105929", "25", 0⟩, ⟨"§ 1", "A20250105929", "33", 0⟩, ⟨"§ 1", "A20250105929", "44", 0⟩, ⟨"§ 1", "A20250105929", "46", 0⟩]
def expectedExtFaults_A20250105929_0 : List ParaFault := []
theorem ext_verified_A20250105929_0 : checkExtParaRefsTo DkLaw.D.A20250105929.law extRefs_A20250105929_0 = expectedExtFaults_A20250105929_0 := by decide +kernel

def extRefs_A20260001329_0 : List ExtParaRef := [⟨"§ 2, stk. 2", "A20260001329", "60", 0⟩]
def expectedExtFaults_A20260001329_0 : List ParaFault := []
theorem ext_verified_A20260001329_0 : checkExtParaRefsTo DkLaw.D.A20260001329.law extRefs_A20260001329_0 = expectedExtFaults_A20260001329_0 := by decide +kernel

def extRefs_B20250083905_0 : List ExtParaRef := [⟨"§ 1", "B20250083905", "16", 0⟩, ⟨"§ 1", "B20250083905", "17", 0⟩, ⟨"§ 4, stk. 4", "B20250083905", "20", 1⟩]
def expectedExtFaults_B20250083905_0 : List ParaFault := []
theorem ext_verified_B20250083905_0 : checkExtParaRefsTo DkLaw.D.B20250083905.law extRefs_B20250083905_0 = expectedExtFaults_B20250083905_0 := by decide +kernel

end DkLaw.C.B20180090605
