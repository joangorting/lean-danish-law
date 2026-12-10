import DkLaw.Basic
import DkLaw.D.A20240028029
import DkLaw.D.A20240046029
import DkLaw.D.A20240100229
import DkLaw.D.A20240102129
import DkLaw.D.A20240165130
import DkLaw.D.A20250122129
import DkLaw.D.A20260020629
import DkLaw.D.A20260064229
import DkLaw.D.A20260068029

namespace DkLaw.C.B20250076805
open DkLaw

def extRefs_A20240028029_0 : List ExtParaRef := [⟨"§ 20, stk. 2", "A20240028029", "120", 0⟩]
def expectedExtFaults_A20240028029_0 : List ParaFault := []
theorem ext_verified_A20240028029_0 : checkExtParaRefsTo DkLaw.D.A20240028029.law extRefs_A20240028029_0 = expectedExtFaults_A20240028029_0 := by decide +kernel

def extRefs_A20240046029_0 : List ExtParaRef := [⟨"§ 5, stk. 5", "A20240046029", "25 a", 0⟩]
def expectedExtFaults_A20240046029_0 : List ParaFault := []
theorem ext_verified_A20240046029_0 : checkExtParaRefsTo DkLaw.D.A20240046029.law extRefs_A20240046029_0 = expectedExtFaults_A20240046029_0 := by decide +kernel

def extRefs_A20240100229_0 : List ExtParaRef := [⟨"§ 24, stk. 1", "A20240100229", "5", 4⟩, ⟨"§ 24, stk. 1", "A20240100229", "5", 6⟩, ⟨"§ 24, stk. 2", "A20240100229", "5", 4⟩, ⟨"§ 24, stk. 2", "A20240100229", "5", 6⟩]
def expectedExtFaults_A20240100229_0 : List ParaFault := [⟨"§ 24, stk. 1", "A20240100229 § 5, stk. 6", "stk_out_of_range"⟩, ⟨"§ 24, stk. 2", "A20240100229 § 5, stk. 6", "stk_out_of_range"⟩]
theorem ext_verified_A20240100229_0 : checkExtParaRefsTo DkLaw.D.A20240100229.law extRefs_A20240100229_0 = expectedExtFaults_A20240100229_0 := by decide +kernel

def extRefs_A20240102129_0 : List ExtParaRef := [⟨"§ 28", "A20240102129", "6", 0⟩]
def expectedExtFaults_A20240102129_0 : List ParaFault := []
theorem ext_verified_A20240102129_0 : checkExtParaRefsTo DkLaw.D.A20240102129.law extRefs_A20240102129_0 = expectedExtFaults_A20240102129_0 := by decide +kernel

def extRefs_A20240165130_0 : List ExtParaRef := [⟨"§ 18, stk. 1", "A20240165130", "24", 0⟩, ⟨"§ 24, stk. 4", "A20240165130", "24", 0⟩]
def expectedExtFaults_A20240165130_0 : List ParaFault := []
theorem ext_verified_A20240165130_0 : checkExtParaRefsTo DkLaw.D.A20240165130.law extRefs_A20240165130_0 = expectedExtFaults_A20240165130_0 := by decide +kernel

def extRefs_A20250122129_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20250122129", "32", 1⟩, ⟨"§ 4, stk. 1", "A20250122129", "32", 1⟩, ⟨"§ 4, stk. 1", "A20250122129", "32", 2⟩, ⟨"§ 4, stk. 2", "A20250122129", "32", 1⟩, ⟨"§ 4, stk. 3", "A20250122129", "32", 2⟩, ⟨"§ 6, stk. 1", "A20250122129", "47", 1⟩, ⟨"§ 6, stk. 6", "A20250122129", "50", 1⟩, ⟨"§ 7, stk. 1", "A20250122129", "50", 1⟩, ⟨"§ 7, stk. 2", "A20250122129", "50", 1⟩, ⟨"§ 8", "A20250122129", "24 a", 6⟩, ⟨"§ 9", "A20250122129", "24 b", 1⟩, ⟨"§ 11, stk. 4", "A20250122129", "50", 1⟩, ⟨"§ 11, stk. 4", "A20250122129", "50", 2⟩, ⟨"§ 12, stk. 1", "A20250122129", "50", 1⟩, ⟨"§ 12, stk. 2", "A20250122129", "50", 1⟩, ⟨"§ 12, stk. 3", "A20250122129", "50", 1⟩, ⟨"§ 12, stk. 4", "A20250122129", "50", 1⟩, ⟨"§ 14", "A20250122129", "51", 0⟩, ⟨"§ 16", "A20250122129", "68 b", 0⟩, ⟨"§ 17", "A20250122129", "32", 1⟩, ⟨"§ 18, stk. 2", "A20250122129", "51", 0⟩, ⟨"§ 21", "A20250122129", "24 b", 1⟩, ⟨"§ 22", "A20250122129", "50", 1⟩, ⟨"§ 23, stk. 1", "A20250122129", "50", 1⟩, ⟨"§ 23, stk. 5", "A20250122129", "45", 0⟩, ⟨"§ 23, stk. 5", "A20250122129", "50", 1⟩, ⟨"§ 25, stk. 1", "A20250122129", "24 b", 1⟩, ⟨"§ 25, stk. 2", "A20250122129", "24 a", 6⟩, ⟨"§ 25, stk. 2", "A20250122129", "24 b", 1⟩, ⟨"§ 25, stk. 2", "A20250122129", "45", 0⟩, ⟨"§ 25, stk. 2", "A20250122129", "50", 1⟩, ⟨"§ 26, stk. 1", "A20250122129", "50", 0⟩, ⟨"§ 26, stk. 2", "A20250122129", "32", 1⟩, ⟨"§ 26, stk. 2", "A20250122129", "50", 0⟩, ⟨"§ 26, stk. 3", "A20250122129", "32", 1⟩, ⟨"§ 26, stk. 3", "A20250122129", "50", 0⟩, ⟨"§ 26, stk. 4", "A20250122129", "64", 0⟩, ⟨"Indledning (hjemmel)", "A20250122129", "6", 2⟩, ⟨"Indledning (hjemmel)", "A20250122129", "24 c", 2⟩, ⟨"Indledning (hjemmel)", "A20250122129", "32", 5⟩, ⟨"Indledning (hjemmel)", "A20250122129", "46", 2⟩, ⟨"Indledning (hjemmel)", "A20250122129", "47", 2⟩, ⟨"Indledning (hjemmel)", "A20250122129", "49", 0⟩, ⟨"Indledning (hjemmel)", "A20250122129", "51", 4⟩, ⟨"Indledning (hjemmel)", "A20250122129", "51 a", 0⟩, ⟨"Indledning (hjemmel)", "A20250122129", "68", 2⟩, ⟨"Indledning (hjemmel)", "A20250122129", "68 b", 2⟩]
def expectedExtFaults_A20250122129_0 : List ParaFault := []
theorem ext_verified_A20250122129_0 : checkExtParaRefsTo DkLaw.D.A20250122129.law extRefs_A20250122129_0 = expectedExtFaults_A20250122129_0 := by decide +kernel

def extRefs_A20260020629_0 : List ExtParaRef := [⟨"§ 18, stk. 1", "A20260020629", "26", 0⟩, ⟨"§ 24, stk. 4", "A20260020629", "26", 0⟩]
def expectedExtFaults_A20260020629_0 : List ParaFault := []
theorem ext_verified_A20260020629_0 : checkExtParaRefsTo DkLaw.D.A20260020629.law extRefs_A20260020629_0 = expectedExtFaults_A20260020629_0 := by decide +kernel

def extRefs_A20260064229_0 : List ExtParaRef := [⟨"§ 18, stk. 1", "A20260064229", "87", 0⟩, ⟨"§ 24, stk. 4", "A20260064229", "87", 0⟩]
def expectedExtFaults_A20260064229_0 : List ParaFault := []
theorem ext_verified_A20260064229_0 : checkExtParaRefsTo DkLaw.D.A20260064229.law extRefs_A20260064229_0 = expectedExtFaults_A20260064229_0 := by decide +kernel

def extRefs_A20260068029_0 : List ExtParaRef := [⟨"§ 29, stk. 1", "A20260068029", "9", 1⟩, ⟨"§ 29, stk. 2", "A20260068029", "9", 1⟩]
def expectedExtFaults_A20260068029_0 : List ParaFault := []
theorem ext_verified_A20260068029_0 : checkExtParaRefsTo DkLaw.D.A20260068029.law extRefs_A20260068029_0 = expectedExtFaults_A20260068029_0 := by decide +kernel

end DkLaw.C.B20250076805
