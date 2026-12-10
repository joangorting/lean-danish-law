import DkLaw.Basic
import DkLaw.D.A20240028029
import DkLaw.D.A20240046029
import DkLaw.D.A20240165130
import DkLaw.D.A20260064129
import DkLaw.D.A20260064229
import DkLaw.D.A20260079329
import DkLaw.D.A20260097029

namespace DkLaw.C.B20260053905
open DkLaw

def extRefs_A20240028029_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20240028029", "126", 0⟩, ⟨"§ 5, stk. 3", "A20240028029", "126", 0⟩, ⟨"§ 6, stk. 1", "A20240028029", "43", 0⟩, ⟨"§ 8, stk. 4", "A20240028029", "131", 0⟩, ⟨"§ 8, stk. 4", "A20240028029", "132", 0⟩, ⟨"§ 8, stk. 4", "A20240028029", "132 a", 0⟩, ⟨"§ 15, stk. 3", "A20240028029", "128", 0⟩, ⟨"Indledning (hjemmel)", "A20240028029", "139", 2⟩]
def expectedExtFaults_A20240028029_0 : List ParaFault := []
theorem ext_verified_A20240028029_0 : checkExtParaRefsTo DkLaw.D.A20240028029.law extRefs_A20240028029_0 = expectedExtFaults_A20240028029_0 := by decide +kernel

def extRefs_A20240046029_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20240046029", "25 a", 7⟩]
def expectedExtFaults_A20240046029_0 : List ParaFault := []
theorem ext_verified_A20240046029_0 : checkExtParaRefsTo DkLaw.D.A20240046029.law extRefs_A20240046029_0 = expectedExtFaults_A20240046029_0 := by decide +kernel

def extRefs_A20240165130_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20240165130", "23", 0⟩]
def expectedExtFaults_A20240165130_0 : List ParaFault := []
theorem ext_verified_A20240165130_0 : checkExtParaRefsTo DkLaw.D.A20240165130.law extRefs_A20240165130_0 = expectedExtFaults_A20240165130_0 := by decide +kernel

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20260064129", "119", 0⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := [⟨"§ 1, stk. 2", "A20260064129 § 119", "missing_para"⟩]
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

def extRefs_A20260064229_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20260064229", "87", 0⟩, ⟨"§ 1, stk. 2", "A20260064229", "90", 1⟩]
def expectedExtFaults_A20260064229_0 : List ParaFault := []
theorem ext_verified_A20260064229_0 : checkExtParaRefsTo DkLaw.D.A20260064229.law extRefs_A20260064229_0 = expectedExtFaults_A20260064229_0 := by decide +kernel

def extRefs_A20260079329_0 : List ExtParaRef := [⟨"§ 8, stk. 4", "A20260079329", "17", 0⟩, ⟨"§ 8, stk. 4", "A20260079329", "18", 0⟩]
def expectedExtFaults_A20260079329_0 : List ParaFault := []
theorem ext_verified_A20260079329_0 : checkExtParaRefsTo DkLaw.D.A20260079329.law extRefs_A20260079329_0 = expectedExtFaults_A20260079329_0 := by decide +kernel

def extRefs_A20260097029_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260097029", "1 a", 0⟩]
def expectedExtFaults_A20260097029_0 : List ParaFault := []
theorem ext_verified_A20260097029_0 : checkExtParaRefsTo DkLaw.D.A20260097029.law extRefs_A20260097029_0 = expectedExtFaults_A20260097029_0 := by decide +kernel

end DkLaw.C.B20260053905
