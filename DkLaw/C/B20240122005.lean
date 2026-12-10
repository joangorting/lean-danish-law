import DkLaw.Basic
import DkLaw.D.A20230027129
import DkLaw.D.A20250033129
import DkLaw.D.A20250128629
import DkLaw.D.A20260040229

namespace DkLaw.C.B20240122005
open DkLaw

def extRefs_A20230027129_0 : List ExtParaRef := [⟨"§ 2", "A20230027129", "2", 2⟩, ⟨"§ 4, stk. 2", "A20230027129", "2", 2⟩, ⟨"§ 12, stk. 1", "A20230027129", "2", 2⟩, ⟨"§ 12, stk. 8", "A20230027129", "4", 3⟩, ⟨"§ 25", "A20230027129", "2", 2⟩, ⟨"§ 25", "A20230027129", "12", 0⟩, ⟨"§ 25", "A20230027129", "14", 0⟩]
def expectedExtFaults_A20230027129_0 : List ParaFault := []
theorem ext_verified_A20230027129_0 : checkExtParaRefsTo DkLaw.D.A20230027129.law extRefs_A20230027129_0 = expectedExtFaults_A20230027129_0 := by decide +kernel

def extRefs_A20250033129_0 : List ExtParaRef := [⟨"§ 22, stk. 3", "A20250033129", "135", 0⟩]
def expectedExtFaults_A20250033129_0 : List ParaFault := []
theorem ext_verified_A20250033129_0 : checkExtParaRefsTo DkLaw.D.A20250033129.law extRefs_A20250033129_0 = expectedExtFaults_A20250033129_0 := by decide +kernel

def extRefs_A20250128629_0 : List ExtParaRef := [⟨"§ 2", "A20250128629", "6", 1⟩, ⟨"§ 2", "A20250128629", "6", 0⟩, ⟨"§ 3, stk. 1", "A20250128629", "37 d", 1⟩, ⟨"§ 17, stk. 5", "A20250128629", "37 d", 1⟩, ⟨"Indledning (hjemmel)", "A20250128629", "37 d", 4⟩, ⟨"Indledning (hjemmel)", "A20250128629", "37 f", 2⟩]
def expectedExtFaults_A20250128629_0 : List ParaFault := []
theorem ext_verified_A20250128629_0 : checkExtParaRefsTo DkLaw.D.A20250128629.law extRefs_A20250128629_0 = expectedExtFaults_A20250128629_0 := by decide +kernel

def extRefs_A20260040229_0 : List ExtParaRef := [⟨"§ 24, stk. 2", "A20260040229", "99", 1⟩]
def expectedExtFaults_A20260040229_0 : List ParaFault := []
theorem ext_verified_A20260040229_0 : checkExtParaRefsTo DkLaw.D.A20260040229.law extRefs_A20260040229_0 = expectedExtFaults_A20260040229_0 := by decide +kernel

end DkLaw.C.B20240122005
