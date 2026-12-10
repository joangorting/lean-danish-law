import DkLaw.Basic
import DkLaw.D.A20230118129
import DkLaw.D.A20240028029
import DkLaw.D.A20240165130
import DkLaw.D.A20250122129
import DkLaw.D.A20260020629
import DkLaw.D.A20260064129
import DkLaw.D.A20260064229
import DkLaw.D.A20260068029
import DkLaw.D.A20260079329
import DkLaw.D.A20260080829

namespace DkLaw.C.B20260058405
open DkLaw

def extRefs_A20230118129_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20230118129", "5", 0⟩, ⟨"§ 1, stk. 1", "A20230118129", "8", 0⟩]
def expectedExtFaults_A20230118129_0 : List ParaFault := []
theorem ext_verified_A20230118129_0 : checkExtParaRefsTo DkLaw.D.A20230118129.law extRefs_A20230118129_0 = expectedExtFaults_A20230118129_0 := by decide +kernel

def extRefs_A20240028029_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20240028029", "123", 1⟩, ⟨"§ 3, stk. 7", "A20240028029", "131", 0⟩, ⟨"§ 3, stk. 7", "A20240028029", "132", 0⟩, ⟨"§ 3, stk. 7", "A20240028029", "132 a", 0⟩, ⟨"§ 14, stk. 1", "A20240028029", "139", 1⟩, ⟨"Indledning (hjemmel)", "A20240028029", "139", 1⟩]
def expectedExtFaults_A20240028029_0 : List ParaFault := []
theorem ext_verified_A20240028029_0 : checkExtParaRefsTo DkLaw.D.A20240028029.law extRefs_A20240028029_0 = expectedExtFaults_A20240028029_0 := by decide +kernel

def extRefs_A20240165130_0 : List ExtParaRef := [⟨"§ 11, stk. 1", "A20240165130", "23", 0⟩]
def expectedExtFaults_A20240165130_0 : List ParaFault := []
theorem ext_verified_A20240165130_0 : checkExtParaRefsTo DkLaw.D.A20240165130.law extRefs_A20240165130_0 = expectedExtFaults_A20240165130_0 := by decide +kernel

def extRefs_A20250122129_0 : List ExtParaRef := [⟨"§ 7, stk. 1", "A20250122129", "49", 0⟩, ⟨"§ 7, stk. 2", "A20250122129", "49", 0⟩, ⟨"§ 14, stk. 4", "A20250122129", "49", 0⟩]
def expectedExtFaults_A20250122129_0 : List ParaFault := []
theorem ext_verified_A20250122129_0 : checkExtParaRefsTo DkLaw.D.A20250122129.law extRefs_A20250122129_0 = expectedExtFaults_A20250122129_0 := by decide +kernel

def extRefs_A20260020629_0 : List ExtParaRef := [⟨"§ 9, stk. 1", "A20260020629", "34", 0⟩, ⟨"§ 9, stk. 2", "A20260020629", "34", 0⟩]
def expectedExtFaults_A20260020629_0 : List ParaFault := []
theorem ext_verified_A20260020629_0 : checkExtParaRefsTo DkLaw.D.A20260020629.law extRefs_A20260020629_0 = expectedExtFaults_A20260020629_0 := by decide +kernel

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 11, stk. 1", "A20260064129", "118", 0⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := []
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

def extRefs_A20260064229_0 : List ExtParaRef := [⟨"§ 11, stk. 1", "A20260064229", "87", 0⟩, ⟨"§ 11, stk. 1", "A20260064229", "90", 1⟩]
def expectedExtFaults_A20260064229_0 : List ParaFault := []
theorem ext_verified_A20260064229_0 : checkExtParaRefsTo DkLaw.D.A20260064229.law extRefs_A20260064229_0 = expectedExtFaults_A20260064229_0 := by decide +kernel

def extRefs_A20260068029_0 : List ExtParaRef := [⟨"§ 14, stk. 3", "A20260068029", "11", 1⟩]
def expectedExtFaults_A20260068029_0 : List ParaFault := []
theorem ext_verified_A20260068029_0 : checkExtParaRefsTo DkLaw.D.A20260068029.law extRefs_A20260068029_0 = expectedExtFaults_A20260068029_0 := by decide +kernel

def extRefs_A20260079329_0 : List ExtParaRef := [⟨"§ 3, stk. 7", "A20260079329", "17", 0⟩, ⟨"§ 3, stk. 7", "A20260079329", "18", 0⟩, ⟨"§ 7, stk. 1", "A20260079329", "69 j", 0⟩, ⟨"§ 7, stk. 2", "A20260079329", "69 j", 0⟩, ⟨"§ 10, stk. 1", "A20260079329", "74 e", 3⟩]
def expectedExtFaults_A20260079329_0 : List ParaFault := []
theorem ext_verified_A20260079329_0 : checkExtParaRefsTo DkLaw.D.A20260079329.law extRefs_A20260079329_0 = expectedExtFaults_A20260079329_0 := by decide +kernel

def extRefs_A20260080829_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20260080829", "47", 0⟩]
def expectedExtFaults_A20260080829_0 : List ParaFault := []
theorem ext_verified_A20260080829_0 : checkExtParaRefsTo DkLaw.D.A20260080829.law extRefs_A20260080829_0 = expectedExtFaults_A20260080829_0 := by decide +kernel

end DkLaw.C.B20260058405
