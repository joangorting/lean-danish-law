import DkLaw.Basic
import DkLaw.D.A20210128429
import DkLaw.D.A20220034130
import DkLaw.D.A20220034230
import DkLaw.D.A20240001229
import DkLaw.D.A20240046029
import DkLaw.D.A20250150029

namespace DkLaw.C.B20230149205
open DkLaw

def extRefs_A20210128429_0 : List ExtParaRef := [⟨"§ 11, stk. 2", "A20210128429", "14", 1⟩]
def expectedExtFaults_A20210128429_0 : List ParaFault := []
theorem ext_verified_A20210128429_0 : checkExtParaRefsTo DkLaw.D.A20210128429.law extRefs_A20210128429_0 = expectedExtFaults_A20210128429_0 := by decide +kernel

def extRefs_A20220034130_0 : List ExtParaRef := [⟨"§ 5, stk. 3", "A20220034130", "122", 0⟩, ⟨"§ 5, stk. 3", "A20220034130", "212", 0⟩, ⟨"§ 8, stk. 1", "A20220034130", "120", 0⟩, ⟨"§ 8, stk. 1", "A20220034130", "122", 0⟩, ⟨"§ 8, stk. 1", "A20220034130", "212", 0⟩, ⟨"§ 8, stk. 2", "A20220034130", "120", 0⟩, ⟨"§ 8, stk. 2", "A20220034130", "212", 0⟩]
def expectedExtFaults_A20220034130_0 : List ParaFault := []
theorem ext_verified_A20220034130_0 : checkExtParaRefsTo DkLaw.D.A20220034130.law extRefs_A20220034130_0 = expectedExtFaults_A20220034130_0 := by decide +kernel

def extRefs_A20220034230_0 : List ExtParaRef := [⟨"§ 5, stk. 3", "A20220034230", "59", 0⟩, ⟨"§ 8, stk. 1", "A20220034230", "54", 0⟩, ⟨"§ 8, stk. 1", "A20220034230", "62", 0⟩, ⟨"§ 8, stk. 1", "A20220034230", "59", 0⟩]
def expectedExtFaults_A20220034230_0 : List ParaFault := []
theorem ext_verified_A20220034230_0 : checkExtParaRefsTo DkLaw.D.A20220034230.law extRefs_A20220034230_0 = expectedExtFaults_A20220034230_0 := by decide +kernel

def extRefs_A20240001229_0 : List ExtParaRef := [⟨"§ 11, stk. 1", "A20240001229", "2", 0⟩, ⟨"§ 11, stk. 1", "A20240001229", "8", 0⟩, ⟨"§ 12, stk. 1", "A20240001229", "73", 0⟩]
def expectedExtFaults_A20240001229_0 : List ParaFault := []
theorem ext_verified_A20240001229_0 : checkExtParaRefsTo DkLaw.D.A20240001229.law extRefs_A20240001229_0 = expectedExtFaults_A20240001229_0 := by decide +kernel

def extRefs_A20240046029_0 : List ExtParaRef := [⟨"§ 11, stk. 1", "A20240046029", "1", 0⟩, ⟨"§ 11, stk. 2", "A20240046029", "1", 0⟩, ⟨"§ 11, stk. 3", "A20240046029", "2", 1⟩, ⟨"§ 11, stk. 3", "A20240046029", "1", 0⟩]
def expectedExtFaults_A20240046029_0 : List ParaFault := []
theorem ext_verified_A20240046029_0 : checkExtParaRefsTo DkLaw.D.A20240046029.law extRefs_A20240046029_0 = expectedExtFaults_A20240046029_0 := by decide +kernel

def extRefs_A20250150029_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250150029", "8 y", 1⟩, ⟨"§ 1, stk. 2", "A20250150029", "8 y", 1⟩, ⟨"§ 1, stk. 2", "A20250150029", "8 y", 3⟩, ⟨"§ 2, stk. 1", "A20250150029", "9 c", 0⟩, ⟨"§ 4, stk. 3", "A20250150029", "9 c", 0⟩, ⟨"§ 5, stk. 1", "A20250150029", "14 g", 0⟩, ⟨"§ 5, stk. 2", "A20250150029", "14 g", 5⟩, ⟨"§ 6", "A20250150029", "14 g", 0⟩, ⟨"§ 7, stk. 1", "A20250150029", "14 g", 0⟩, ⟨"§ 7, stk. 2", "A20250150029", "14 g", 0⟩, ⟨"§ 10, stk. 2", "A20250150029", "14 g", 7⟩, ⟨"Indledning (hjemmel)", "A20250150029", "8 y", 5⟩, ⟨"Indledning (hjemmel)", "A20250150029", "9 c", 5⟩, ⟨"Indledning (hjemmel)", "A20250150029", "14 g", 6⟩, ⟨"Indledning (hjemmel)", "A20250150029", "14 g", 7⟩, ⟨"Indledning (hjemmel)", "A20250150029", "32 d", 0⟩]
def expectedExtFaults_A20250150029_0 : List ParaFault := []
theorem ext_verified_A20250150029_0 : checkExtParaRefsTo DkLaw.D.A20250150029.law extRefs_A20250150029_0 = expectedExtFaults_A20250150029_0 := by decide +kernel

end DkLaw.C.B20230149205
