import DkLaw.Basic
import DkLaw.D.A20240028029
import DkLaw.D.A20240046029
import DkLaw.D.A20240100229
import DkLaw.D.A20240165130
import DkLaw.D.A20260020629
import DkLaw.D.A20260064229

namespace DkLaw.C.B20250076905
open DkLaw

def extRefs_A20240028029_0 : List ExtParaRef := [⟨"§ 21, stk. 2", "A20240028029", "120", 0⟩]
def expectedExtFaults_A20240028029_0 : List ParaFault := []
theorem ext_verified_A20240028029_0 : checkExtParaRefsTo DkLaw.D.A20240028029.law extRefs_A20240028029_0 = expectedExtFaults_A20240028029_0 := by decide +kernel

def extRefs_A20240046029_0 : List ExtParaRef := [⟨"§ 5, stk. 2", "A20240046029", "25 a", 0⟩]
def expectedExtFaults_A20240046029_0 : List ParaFault := []
theorem ext_verified_A20240046029_0 : checkExtParaRefsTo DkLaw.D.A20240046029.law extRefs_A20240046029_0 = expectedExtFaults_A20240046029_0 := by decide +kernel

def extRefs_A20240100229_0 : List ExtParaRef := [⟨"§ 7, stk. 1", "A20240100229", "5", 1⟩, ⟨"§ 7, stk. 1", "A20240100229", "5", 3⟩, ⟨"§ 7, stk. 2", "A20240100229", "5", 1⟩, ⟨"§ 7, stk. 2", "A20240100229", "5", 3⟩]
def expectedExtFaults_A20240100229_0 : List ParaFault := []
theorem ext_verified_A20240100229_0 : checkExtParaRefsTo DkLaw.D.A20240100229.law extRefs_A20240100229_0 = expectedExtFaults_A20240100229_0 := by decide +kernel

def extRefs_A20240165130_0 : List ExtParaRef := [⟨"§ 7, stk. 4", "A20240165130", "24", 0⟩, ⟨"§ 19", "A20240165130", "24", 0⟩]
def expectedExtFaults_A20240165130_0 : List ParaFault := []
theorem ext_verified_A20240165130_0 : checkExtParaRefsTo DkLaw.D.A20240165130.law extRefs_A20240165130_0 = expectedExtFaults_A20240165130_0 := by decide +kernel

def extRefs_A20260020629_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20260020629", "27", 1⟩, ⟨"§ 3, stk. 1", "A20260020629", "27", 1⟩, ⟨"§ 3, stk. 1", "A20260020629", "27", 2⟩, ⟨"§ 3, stk. 2", "A20260020629", "27", 1⟩, ⟨"§ 3, stk. 3", "A20260020629", "27", 2⟩, ⟨"§ 4, stk. 4", "A20260020629", "33", 1⟩, ⟨"§ 6, stk. 1", "A20260020629", "35", 1⟩, ⟨"§ 6, stk. 6", "A20260020629", "35", 1⟩, ⟨"§ 7, stk. 4", "A20260020629", "26", 0⟩, ⟨"§ 8, stk. 1", "A20260020629", "33", 1⟩, ⟨"§ 8, stk. 7", "A20260020629", "27", 1⟩, ⟨"§ 8, stk. 8", "A20260020629", "35", 1⟩, ⟨"§ 10, stk. 2", "A20260020629", "35", 1⟩, ⟨"§ 12, stk. 3", "A20260020629", "35", 1⟩, ⟨"§ 12, stk. 3", "A20260020629", "34", 0⟩, ⟨"§ 13, stk. 1", "A20260020629", "35", 1⟩, ⟨"§ 13, stk. 2", "A20260020629", "35", 1⟩, ⟨"§ 13, stk. 3", "A20260020629", "35", 1⟩, ⟨"§ 13, stk. 4", "A20260020629", "35", 1⟩, ⟨"§ 15, stk. 1", "A20260020629", "36", 1⟩, ⟨"§ 15, stk. 2", "A20260020629", "36", 1⟩, ⟨"§ 17", "A20260020629", "48 a", 0⟩, ⟨"§ 18", "A20260020629", "27", 1⟩, ⟨"§ 19", "A20260020629", "26", 0⟩, ⟨"§ 22", "A20260020629", "35", 1⟩, ⟨"Indledning (hjemmel)", "A20260020629", "27", 4⟩, ⟨"Indledning (hjemmel)", "A20260020629", "32", 2⟩, ⟨"Indledning (hjemmel)", "A20260020629", "33", 2⟩, ⟨"Indledning (hjemmel)", "A20260020629", "34", 0⟩, ⟨"Indledning (hjemmel)", "A20260020629", "36", 4⟩, ⟨"Indledning (hjemmel)", "A20260020629", "48 a", 2⟩]
def expectedExtFaults_A20260020629_0 : List ParaFault := []
theorem ext_verified_A20260020629_0 : checkExtParaRefsTo DkLaw.D.A20260020629.law extRefs_A20260020629_0 = expectedExtFaults_A20260020629_0 := by decide +kernel

def extRefs_A20260064229_0 : List ExtParaRef := [⟨"§ 7, stk. 4", "A20260064229", "87", 0⟩, ⟨"§ 19", "A20260064229", "87", 0⟩]
def expectedExtFaults_A20260064229_0 : List ParaFault := []
theorem ext_verified_A20260064229_0 : checkExtParaRefsTo DkLaw.D.A20260064229.law extRefs_A20260064229_0 = expectedExtFaults_A20260064229_0 := by decide +kernel

end DkLaw.C.B20250076905
