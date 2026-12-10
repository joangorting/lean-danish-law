import DkLaw.Basic
import DkLaw.D.A20250033129
import DkLaw.D.A20260040229
import DkLaw.D.A20260054429
import DkLaw.D.B20260016805
import DkLaw.D.B20260089105

namespace DkLaw.C.B20250167705
open DkLaw

def extRefs_A20250033129_0 : List ExtParaRef := [⟨"§ 5, stk. 5", "A20250033129", "135", 0⟩]
def expectedExtFaults_A20250033129_0 : List ParaFault := []
theorem ext_verified_A20250033129_0 : checkExtParaRefsTo DkLaw.D.A20250033129.law extRefs_A20250033129_0 = expectedExtFaults_A20250033129_0 := by decide +kernel

def extRefs_A20260040229_0 : List ExtParaRef := [⟨"§ 3, stk. 2", "A20260040229", "99", 1⟩]
def expectedExtFaults_A20260040229_0 : List ParaFault := []
theorem ext_verified_A20260040229_0 : checkExtParaRefsTo DkLaw.D.A20260040229.law extRefs_A20260040229_0 = expectedExtFaults_A20260040229_0 := by decide +kernel

def extRefs_A20260054429_0 : List ExtParaRef := [⟨"§ 4, stk. 1", "A20260054429", "22", 4⟩, ⟨"§ 4, stk. 1", "A20260054429", "22", 5⟩, ⟨"Indledning (hjemmel)", "A20260054429", "69 b", 2⟩]
def expectedExtFaults_A20260054429_0 : List ParaFault := []
theorem ext_verified_A20260054429_0 : checkExtParaRefsTo DkLaw.D.A20260054429.law extRefs_A20260054429_0 = expectedExtFaults_A20260054429_0 := by decide +kernel

def extRefs_B20260016805_0 : List ExtParaRef := [⟨"§ 4, stk. 1", "B20260016805", "2", 0⟩, ⟨"§ 4, stk. 1", "B20260016805", "31", 1⟩, ⟨"§ 4, stk. 1", "B20260016805", "32", 0⟩, ⟨"§ 4, stk. 1", "B20260016805", "23", 0⟩, ⟨"§ 4, stk. 1", "B20260016805", "24", 0⟩, ⟨"§ 4, stk. 1", "B20260016805", "27", 2⟩, ⟨"§ 4, stk. 1", "B20260016805", "28", 2⟩, ⟨"§ 4, stk. 1", "B20260016805", "34", 2⟩, ⟨"§ 4, stk. 1", "B20260016805", "36", 2⟩, ⟨"§ 4, stk. 2", "B20260016805", "27", 0⟩, ⟨"§ 4, stk. 2", "B20260016805", "39", 0⟩, ⟨"§ 4, stk. 8", "B20260016805", "10", 3⟩, ⟨"§ 4, stk. 8", "B20260016805", "29", 3⟩, ⟨"§ 7, stk. 5", "B20260016805", "5", 0⟩, ⟨"§ 7, stk. 6", "B20260016805", "5", 0⟩]
def expectedExtFaults_B20260016805_0 : List ParaFault := []
theorem ext_verified_B20260016805_0 : checkExtParaRefsTo DkLaw.D.B20260016805.law extRefs_B20260016805_0 = expectedExtFaults_B20260016805_0 := by decide +kernel

def extRefs_B20260089105_0 : List ExtParaRef := [⟨"§ 4, stk. 8", "B20260089105", "2", 0⟩]
def expectedExtFaults_B20260089105_0 : List ParaFault := []
theorem ext_verified_B20260089105_0 : checkExtParaRefsTo DkLaw.D.B20260089105.law extRefs_B20260089105_0 = expectedExtFaults_B20260089105_0 := by decide +kernel

end DkLaw.C.B20250167705
