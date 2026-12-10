import DkLaw.Basic
import DkLaw.D.A20210183629
import DkLaw.D.A20240001229
import DkLaw.D.A20240020929
import DkLaw.D.A20250020729
import DkLaw.D.A20250105929
import DkLaw.D.A20250117629
import DkLaw.D.A20250150029
import DkLaw.D.A20260098429

namespace DkLaw.C.B20180129505
open DkLaw

def extRefs_A20210183629_0 : List ExtParaRef := [⟨"§ 24, stk. 1", "A20210183629", "3", 6⟩, ⟨"§ 25, stk. 4", "A20210183629", "11", 1⟩, ⟨"§ 25, stk. 4", "A20210183629", "11", 2⟩, ⟨"§ 25, stk. 4", "A20210183629", "11", 3⟩]
def expectedExtFaults_A20210183629_0 : List ParaFault := []
theorem ext_verified_A20210183629_0 : checkExtParaRefsTo DkLaw.D.A20210183629.law extRefs_A20210183629_0 = expectedExtFaults_A20210183629_0 := by decide +kernel

def extRefs_A20240001229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240001229", "6", 2⟩]
def expectedExtFaults_A20240001229_0 : List ParaFault := []
theorem ext_verified_A20240001229_0 : checkExtParaRefsTo DkLaw.D.A20240001229.law extRefs_A20240001229_0 = expectedExtFaults_A20240001229_0 := by decide +kernel

def extRefs_A20240020929_0 : List ExtParaRef := [⟨"§ 29", "A20240020929", "1", 1⟩]
def expectedExtFaults_A20240020929_0 : List ParaFault := []
theorem ext_verified_A20240020929_0 : checkExtParaRefsTo DkLaw.D.A20240020929.law extRefs_A20240020929_0 = expectedExtFaults_A20240020929_0 := by decide +kernel

def extRefs_A20250020729_0 : List ExtParaRef := [⟨"§ 28, stk. 1", "A20250020729", "5", 1⟩, ⟨"§ 28, stk. 2", "A20250020729", "5", 3⟩, ⟨"§ 31", "A20250020729", "1", 0⟩, ⟨"§ 31", "A20250020729", "4", 0⟩]
def expectedExtFaults_A20250020729_0 : List ParaFault := []
theorem ext_verified_A20250020729_0 : checkExtParaRefsTo DkLaw.D.A20250020729.law extRefs_A20250020729_0 = expectedExtFaults_A20250020729_0 := by decide +kernel

def extRefs_A20250105929_0 : List ExtParaRef := [⟨"§ 18", "A20250105929", "13", 0⟩, ⟨"§ 18", "A20250105929", "14", 0⟩, ⟨"§ 30", "A20250105929", "1", 0⟩, ⟨"§ 30", "A20250105929", "2", 0⟩, ⟨"§ 30", "A20250105929", "4", 0⟩, ⟨"§ 30", "A20250105929", "5", 0⟩, ⟨"§ 30", "A20250105929", "46", 0⟩, ⟨"§ 31", "A20250105929", "25", 0⟩, ⟨"§ 32", "A20250105929", "12", 0⟩, ⟨"§ 32", "A20250105929", "14", 0⟩, ⟨"§ 33", "A20250105929", "31", 0⟩]
def expectedExtFaults_A20250105929_0 : List ParaFault := []
theorem ext_verified_A20250105929_0 : checkExtParaRefsTo DkLaw.D.A20250105929.law extRefs_A20250105929_0 = expectedExtFaults_A20250105929_0 := by decide +kernel

def extRefs_A20250117629_0 : List ExtParaRef := [⟨"§ 14, stk. 2", "A20250117629", "25", 6⟩]
def expectedExtFaults_A20250117629_0 : List ParaFault := []
theorem ext_verified_A20250117629_0 : checkExtParaRefsTo DkLaw.D.A20250117629.law extRefs_A20250117629_0 = expectedExtFaults_A20250117629_0 := by decide +kernel

def extRefs_A20250150029_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250150029", "29", 0⟩, ⟨"§ 12", "A20250150029", "8", 4⟩, ⟨"§ 12", "A20250150029", "9", 5⟩, ⟨"§ 12", "A20250150029", "9 a", 9⟩, ⟨"§ 12", "A20250150029", "9 b", 4⟩, ⟨"§ 12", "A20250150029", "31", 3⟩, ⟨"§ 21, stk. 1", "A20250150029", "29", 0⟩, ⟨"§ 33", "A20250150029", "13", 0⟩, ⟨"§ 36, stk. 1", "A20250150029", "5 g", 0⟩, ⟨"§ 36, stk. 1", "A20250150029", "33", 5⟩, ⟨"§ 36, stk. 1", "A20250150029", "5 i", 0⟩, ⟨"§ 36, stk. 4", "A20250150029", "33 h", 0⟩]
def expectedExtFaults_A20250150029_0 : List ParaFault := []
theorem ext_verified_A20250150029_0 : checkExtParaRefsTo DkLaw.D.A20250150029.law extRefs_A20250150029_0 = expectedExtFaults_A20250150029_0 := by decide +kernel

def extRefs_A20260098429_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260098429", "1", 1⟩, ⟨"§ 1, stk. 1", "A20260098429", "31 a", 0⟩, ⟨"§ 36, stk. 4", "A20260098429", "12", 0⟩]
def expectedExtFaults_A20260098429_0 : List ParaFault := []
theorem ext_verified_A20260098429_0 : checkExtParaRefsTo DkLaw.D.A20260098429.law extRefs_A20260098429_0 = expectedExtFaults_A20260098429_0 := by decide +kernel

end DkLaw.C.B20180129505
