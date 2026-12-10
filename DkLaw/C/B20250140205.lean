import DkLaw.Basic
import DkLaw.D.A20240103129
import DkLaw.D.A20250128629
import DkLaw.D.A20260042829
import DkLaw.D.A20260046529
import DkLaw.D.A20260054429

namespace DkLaw.C.B20250140205
open DkLaw

def extRefs_A20240103129_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240103129", "56 b", 5⟩]
def expectedExtFaults_A20240103129_0 : List ParaFault := []
theorem ext_verified_A20240103129_0 : checkExtParaRefsTo DkLaw.D.A20240103129.law extRefs_A20240103129_0 = expectedExtFaults_A20240103129_0 := by decide +kernel

def extRefs_A20250128629_0 : List ExtParaRef := [⟨"§ 2", "A20250128629", "2", 1⟩, ⟨"§ 2", "A20250128629", "2", 2⟩, ⟨"§ 3, stk. 1", "A20250128629", "2", 1⟩, ⟨"§ 3, stk. 1", "A20250128629", "2", 2⟩, ⟨"§ 3, stk. 2", "A20250128629", "2", 2⟩, ⟨"§ 4, stk. 2", "A20250128629", "2", 2⟩, ⟨"§ 14, stk. 5", "A20250128629", "2", 1⟩, ⟨"§ 14, stk. 5", "A20250128629", "2", 2⟩, ⟨"§ 21", "A20250128629", "2", 2⟩, ⟨"§ 25, stk. 4", "A20250128629", "2", 2⟩, ⟨"Indledning (hjemmel)", "A20250128629", "36", 3⟩, ⟨"Indledning (hjemmel)", "A20250128629", "44 b", 1⟩, ⟨"Indledning (hjemmel)", "A20250128629", "50", 0⟩, ⟨"Indledning (hjemmel)", "A20250128629", "52", 0⟩]
def expectedExtFaults_A20250128629_0 : List ParaFault := []
theorem ext_verified_A20250128629_0 : checkExtParaRefsTo DkLaw.D.A20250128629.law extRefs_A20250128629_0 = expectedExtFaults_A20250128629_0 := by decide +kernel

def extRefs_A20260042829_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260042829", "6 b", 5⟩, ⟨"Indledning (hjemmel)", "A20260042829", "8 a", 1⟩, ⟨"Indledning (hjemmel)", "A20260042829", "8 b", 0⟩, ⟨"Indledning (hjemmel)", "A20260042829", "9", 2⟩]
def expectedExtFaults_A20260042829_0 : List ParaFault := []
theorem ext_verified_A20260042829_0 : checkExtParaRefsTo DkLaw.D.A20260042829.law extRefs_A20260042829_0 = expectedExtFaults_A20260042829_0 := by decide +kernel

def extRefs_A20260046529_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260046529", "25 a", 1⟩, ⟨"Indledning (hjemmel)", "A20260046529", "25 b", 0⟩, ⟨"Indledning (hjemmel)", "A20260046529", "26 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260046529", "30", 5⟩, ⟨"Indledning (hjemmel)", "A20260046529", "34", 2⟩]
def expectedExtFaults_A20260046529_0 : List ParaFault := []
theorem ext_verified_A20260046529_0 : checkExtParaRefsTo DkLaw.D.A20260046529.law extRefs_A20260046529_0 = expectedExtFaults_A20260046529_0 := by decide +kernel

def extRefs_A20260054429_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260054429", "63 a", 1⟩, ⟨"Indledning (hjemmel)", "A20260054429", "63 a", 3⟩, ⟨"Indledning (hjemmel)", "A20260054429", "63 a", 5⟩, ⟨"Indledning (hjemmel)", "A20260054429", "63 a", 8⟩, ⟨"Indledning (hjemmel)", "A20260054429", "68 a", 1⟩, ⟨"Indledning (hjemmel)", "A20260054429", "84", 9⟩, ⟨"Indledning (hjemmel)", "A20260054429", "88", 0⟩, ⟨"Indledning (hjemmel)", "A20260054429", "90", 1⟩, ⟨"Indledning (hjemmel)", "A20260054429", "92 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260054429", "92 b", 1⟩]
def expectedExtFaults_A20260054429_0 : List ParaFault := []
theorem ext_verified_A20260054429_0 : checkExtParaRefsTo DkLaw.D.A20260054429.law extRefs_A20260054429_0 = expectedExtFaults_A20260054429_0 := by decide +kernel

end DkLaw.C.B20250140205
