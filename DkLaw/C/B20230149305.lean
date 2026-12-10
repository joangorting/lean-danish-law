import DkLaw.Basic
import DkLaw.D.A20240101429
import DkLaw.D.A20240102129
import DkLaw.D.A20260095329
import DkLaw.D.B20250134005

namespace DkLaw.C.B20230149305
open DkLaw

def extRefs_A20240101429_0 : List ExtParaRef := [⟨"§ 1", "A20240101429", "8 a", 0⟩, ⟨"§ 6, stk. 1", "A20240101429", "8", 2⟩, ⟨"§ 13", "A20240101429", "8", 2⟩, ⟨"Indledning (hjemmel)", "A20240101429", "8 a", 0⟩]
def expectedExtFaults_A20240101429_0 : List ParaFault := []
theorem ext_verified_A20240101429_0 : checkExtParaRefsTo DkLaw.D.A20240101429.law extRefs_A20240101429_0 = expectedExtFaults_A20240101429_0 := by decide +kernel

def extRefs_A20240102129_0 : List ExtParaRef := [⟨"§ 1", "A20240102129", "14 a", 0⟩, ⟨"§ 3, stk. 1", "A20240102129", "7", 1⟩, ⟨"§ 3, stk. 2", "A20240102129", "4", 2⟩, ⟨"§ 4, stk. 2", "A20240102129", "7 a", 2⟩, ⟨"§ 4, stk. 2", "A20240102129", "7 a", 3⟩, ⟨"§ 4, stk. 2", "A20240102129", "7 a", 4⟩, ⟨"§ 4, stk. 2", "A20240102129", "7 a", 5⟩, ⟨"§ 4, stk. 3", "A20240102129", "10", 1⟩, ⟨"§ 4, stk. 3", "A20240102129", "10", 3⟩, ⟨"§ 6, stk. 2", "A20240102129", "4", 2⟩, ⟨"§ 13", "A20240102129", "7 a", 0⟩, ⟨"Indledning (hjemmel)", "A20240102129", "14 a", 0⟩]
def expectedExtFaults_A20240102129_0 : List ParaFault := []
theorem ext_verified_A20240102129_0 : checkExtParaRefsTo DkLaw.D.A20240102129.law extRefs_A20240102129_0 = expectedExtFaults_A20240102129_0 := by decide +kernel

def extRefs_A20260095329_0 : List ExtParaRef := [⟨"§ 4, stk. 1", "A20260095329", "17 a", 1⟩, ⟨"§ 4, stk. 1", "A20260095329", "17 a", 2⟩, ⟨"§ 5, stk. 1", "A20260095329", "17 a", 1⟩, ⟨"§ 5, stk. 1", "A20260095329", "17 a", 2⟩, ⟨"§ 9, stk. 1", "A20260095329", "17 a", 1⟩, ⟨"§ 9, stk. 1", "A20260095329", "17 a", 2⟩]
def expectedExtFaults_A20260095329_0 : List ParaFault := []
theorem ext_verified_A20260095329_0 : checkExtParaRefsTo DkLaw.D.A20260095329.law extRefs_A20260095329_0 = expectedExtFaults_A20260095329_0 := by decide +kernel

def extRefs_B20250134005_0 : List ExtParaRef := [⟨"§ 7", "B20250134005", "11", 1⟩, ⟨"§ 7", "B20250134005", "11", 3⟩]
def expectedExtFaults_B20250134005_0 : List ParaFault := []
theorem ext_verified_B20250134005_0 : checkExtParaRefsTo DkLaw.D.B20250134005.law extRefs_B20250134005_0 = expectedExtFaults_B20250134005_0 := by decide +kernel

end DkLaw.C.B20230149305
